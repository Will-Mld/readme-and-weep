#!/usr/bin/env python3
"""Velm: a disguised language. Source-to-source translator Velm -> ALGOL 60 text (compiled by MARST + gcc).

Interface (stable):
    LANG, FENCE_LABEL
    to_algol(src)         -> (algol_text or None, error_text or None, leaks_dict)
    to_velm_messages(text)-> str      (compiler/runtime messages, translated back to Velm words)
    extract_code(reply)   -> str|None
    sanitize(text)        -> (text, n)

Velm is ALGOL 60 with new vocabulary and four changed rules (by-name list instead of value list, one operator
rank grouping from the right, exclusive for-limit, exclusive array upper bound).  Standard library only; no
dependence on the current directory.
"""
import collections
import re
import sys

LANG = "Velm"
FENCE_LABEL = "velm"

KEYWORDS = {      # ALGOL word -> Velm word.  "value" is the by-name list keyword.
    "begin": "soru", "end": "nelo", "if": "kiv", "then": "dau", "else": "mez", "for": "rax", "do": "pul",
    "step": "jeb", "until": "gom", "while": "fub", "goto": "zaq", "comment": "lyn", "own": "bix",
    "integer": "tek", "real": "wob", "Boolean": "cay", "array": "hup", "switch": "ruz", "procedure": "dov",
    "string": "fen", "label": "gix", "value": "vok", "true": "lej", "false": "pyx",
}
LIBRARY = {
    "outinteger": "skn", "outreal": "skr", "outstring": "sks", "outchar": "skc", "outterminator": "sksep",
    "ininteger": "lgn", "inreal": "lgr", "inchar": "lgc",
}
FROM_VELM = {v: k for k, v in KEYWORDS.items()}
LIB_FROM_VELM = {v: k for k, v in LIBRARY.items()}
ALGOL_WORDS = {k.lower() for k in KEYWORDS} | {"go", "inline"} | set(LIBRARY)
MANGLE = "qx"
W = KEYWORDS

UNICODE_OPS = {"×": "*", "÷": "%", "↑": "^", "≤": "<=", "≥": ">=", "≠": "!=", "≡": "==", "⊃": "->",
               "∨": "|", "∧": "&", "¬": "!"}
NUMBER = r"(?:\d+(?:\.\d*)?|\.\d+)(?:[#₁]?₀?[+-]?\d+)?"
TOKEN = re.compile(
    r'(?P<ws>\s+)|(?P<str>"(?:\\.|[^"\\\n])*")|(?P<num>(?:\d+(?:\.\d*)?|\.\d+)(?:(?:#|₁₀)[+-]?\d+)?|(?:#|₁₀)[+-]?\d+)'
    r'|(?P<word>[A-Za-z][A-Za-z0-9]*)'
    r'|(?P<op>:=|<=|>=|!=|==|->|\*\*|[-+*/%^<>=|&!,;:()\[\]×÷↑≤≥≠≡⊃∨∧¬])')


class VelmError(Exception):
    def __init__(self, line, msg):
        Exception.__init__(self, f"line {line}: {msg}")
        self.line, self.msg = line, msg


class Tok:
    __slots__ = ("kind", "text", "out", "line")

    def __init__(self, kind, text, out, line):
        self.kind, self.text, self.out, self.line = kind, text, out, line   # kind: kw id num str op eof

    def show(self):
        if self.kind == "eof":
            return "the end of the text"
        return f"'{self.text}'"


# ----------------------------------------------------------------------------- lexer
def lex(src):
    leaks = collections.Counter()
    toks = []
    i, line, n = 0, 1, len(src)
    END, ELSE = W["end"], W["else"]
    while i < n:
        m = TOKEN.match(src, i)
        if not m:
            ch = src[i]
            if ch == '"':
                raise VelmError(line, "a string is not closed on its line")
            raise VelmError(line, f"the character '{ch}' is not part of the language")
        i = m.end()
        kind = m.lastgroup
        t = m.group(0)
        if kind == "ws":
            line += t.count("\n")
            continue
        if kind == "str":
            toks.append(Tok("str", t, t, line))
        elif kind == "num":
            toks.append(Tok("num", t, t.replace("₁₀", "#"), line))
        elif kind == "op":
            toks.append(Tok("op", UNICODE_OPS.get(t, t), UNICODE_OPS.get(t, t), line))
        else:
            if t in FROM_VELM:
                a = FROM_VELM[t]
                prev = toks[-1] if toks else None
                if a == "comment":
                    if prev is None or (prev.kind == "kw" and prev.out == "begin") or \
                            (prev.kind == "op" and prev.text == ";"):
                        j = src.find(";", i)
                        if j < 0:
                            raise VelmError(line, "a comment is not closed by ';'")
                        line += src.count("\n", i, j + 1)
                        i = j + 1
                        continue
                toks.append(Tok("kw", t, a, line))
                if a == "end":       # text up to the next end, else or ';' is a note
                    j = i
                    while j < n:
                        c = src[j]
                        if c == ";":
                            break
                        mm = re.compile(r"[A-Za-z0-9]+").match(src, j)
                        if mm:
                            if mm.group(0) in (END, ELSE):
                                break
                            j = mm.end()
                            continue
                        j += 1
                    line += src.count("\n", i, j)
                    i = j
            elif t in LIB_FROM_VELM:
                toks.append(Tok("id", t, LIB_FROM_VELM[t], line))
            elif t.lower() in ALGOL_WORDS:
                leaks[t] += 1
                toks.append(Tok("id", t, MANGLE + t, line))
            else:
                toks.append(Tok("id", t, t, line))
    toks.append(Tok("eof", "", "", line))
    return toks, dict(leaks)


# ----------------------------------------------------------------------------- parser / emitter
class Node:
    __slots__ = ("p", "compound")

    def __init__(self, p, compound=False):
        self.p, self.compound = p, compound        # p: list of (text, line)


def P(t, text=None):
    return (t.out if text is None else text, t.line)


def S(text, line=0):
    return (text, line)


TYPES = ("integer", "real", "Boolean")
AOPS = ("+", "-", "*", "/", "%", "^", "**")
RELOPS = ("<", "<=", "=", ">=", ">", "!=")


class Parser:
    def __init__(self, toks):
        self.t = toks
        self.i = 0
        self.n = 0

    # ---- token helpers
    @property
    def tok(self):
        return self.t[self.i]

    def peek(self, k=1):
        return self.t[min(self.i + k, len(self.t) - 1)]

    def next(self):
        t = self.t[self.i]
        if t.kind != "eof":
            self.i += 1
        return t

    def is_kw(self, a, t=None):
        t = t or self.tok
        return t.kind == "kw" and t.out == a

    def is_op(self, s, t=None):
        t = t or self.tok
        return t.kind == "op" and t.text == s

    def fail(self, msg, t=None):
        t = t or self.tok
        raise VelmError(t.line, msg)

    def expect_op(self, s, what=None):
        if not self.is_op(s):
            self.fail(f"'{s}' expected{what or ''}, found {self.tok.show()}")
        return self.next()

    def expect_kw(self, a):
        if not self.is_kw(a):
            self.fail(f"'{W[a]}' expected, found {self.tok.show()}")
        return self.next()

    def ident(self, what="a name"):
        if self.tok.kind != "id":
            self.fail(f"{what} expected, found {self.tok.show()}")
        return self.next()

    def delim_len(self):
        """tokens in a parameter delimiter ') letterstring : (' at the current position, else 0"""
        if not self.is_op(")"):
            return 0
        k = 1
        while self.peek(k).kind == "id":
            k += 1
        if k > 1 and self.is_op(":", self.peek(k)) and self.is_op("(", self.peek(k + 1)):
            return k + 2
        return 0

    # ---- expressions
    def expr(self):
        if self.is_kw("if"):
            k = self.next()
            c = self.expr()
            d = self.expect_kw("then")
            a = self.equiv()
            e = self.expect_kw("else")
            b = self.expr()
            return Node([P(k)] + c.p + [P(d)] + a.p + [P(e)] + b.p, True)
        return self.equiv()

    def chain(self, sub, ops):
        a = sub()
        while self.tok.kind == "op" and self.tok.text in ops:
            o = self.next()
            b = sub()
            a = Node(a.p + [P(o)] + b.p, False)
        return a

    def equiv(self):
        return self.chain(self.impl, ("==",))

    def impl(self):
        return self.chain(self.orx, ("->",))

    def orx(self):
        return self.chain(self.andx, ("|",))

    def andx(self):
        return self.chain(self.notx, ("&",))

    def notx(self):
        if self.is_op("!"):
            o = self.next()
            a = self.notx()
            return Node([P(o)] + a.p, False)
        return self.rel()

    def rel(self):
        a = self.arith()
        if self.tok.kind == "op" and self.tok.text in RELOPS:
            o = self.next()
            b = self.arith()
            return Node(self.wrap(a) + [P(o)] + self.wrap(b), False)
        return a

    @staticmethod
    def wrap(n):
        return ([S("(")] + n.p + [S(")")]) if n.compound else n.p

    def arith(self, signed=True):
        sign = None
        if self.tok.kind == "op" and self.tok.text in ("+", "-"):
            if not signed:
                self.fail("a sign may stand only at the beginning of an arithmetic expression")
            sign = self.next()
        first = self.primary()
        more = self.tok.kind == "op" and self.tok.text in AOPS
        if sign is not None:
            fp = [P(sign)] + first.p
            if more:
                fp = [S("(", sign.line)] + fp + [S(")")]
            first = Node(fp, True)
        if not more:
            return first
        o = self.next()
        rest = self.arith(False)
        return Node(first.p + [P(o)] + self.wrap(rest), True)

    def actuals(self):
        """after '(' : a list of actual parameters"""
        out = []
        while True:
            e = self.expr()
            out += e.p
            if self.is_op(","):
                out.append(P(self.next()))
                continue
            dl = self.delim_len()
            if dl:
                for _ in range(dl):
                    self.next()
                out.append(S(",", self.t[self.i - 1].line))
                continue
            if self.is_op(")"):
                return out
            self.fail(f"',' or ')' expected, found {self.tok.show()}")

    def subscripts(self):
        out = []
        while True:
            out += self.expr().p
            if self.is_op(","):
                out.append(P(self.next()))
                continue
            return out

    def primary(self):
        t = self.tok
        if t.kind in ("num", "str"):
            self.next()
            return Node([P(t)])
        if t.kind == "kw" and t.out in ("true", "false"):
            self.next()
            return Node([P(t)])
        if t.kind == "id":
            self.next()
            p = [P(t)]
            if self.is_op("["):
                p.append(P(self.next()))
                p += self.subscripts()
                p.append(P(self.expect_op("]", " to close the subscripts")))
            elif self.is_op("("):
                p.append(P(self.next()))
                p += self.actuals()
                p.append(P(self.next()))
            return Node(p)
        if self.is_op("("):
            o = self.next()
            e = self.expr()
            c = self.expect_op(")", " to close the parenthesis")
            return Node([P(o)] + e.p + [P(c)])
        self.fail(f"an operand expected, found {t.show()}")

    # ---- declarations
    def starts_decl(self):
        t = self.tok
        return t.kind == "kw" and t.out in ("own", "integer", "real", "Boolean", "array", "switch", "procedure")

    def declaration(self):
        p = []
        if self.is_kw("own"):
            p.append(P(self.next()))
        typ = None
        if self.tok.kind == "kw" and self.tok.out in TYPES:
            typ = self.next()
            p.append(P(typ))
        if self.is_kw("array"):
            p.append(P(self.next()))
            return p + self.array_list()
        if self.is_kw("procedure"):
            return p + self.proc_decl()
        if self.is_kw("switch"):
            if typ is not None or p:
                self.fail("a type cannot stand before a switch")
            p.append(P(self.next()))
            p.append(P(self.ident("a switch name")))
            p.append(P(self.expect_op(":=")))
            while True:
                p += self.expr().p
                if self.is_op(","):
                    p.append(P(self.next()))
                    continue
                return p
        if typ is None:
            self.fail(f"a declaration expected, found {self.tok.show()}")
        while True:
            p.append(P(self.ident("a variable name")))
            if self.is_op(","):
                p.append(P(self.next()))
                continue
            return p

    def array_list(self):
        p = []
        while True:
            p.append(P(self.ident("an array name")))
            if self.is_op(","):
                p.append(P(self.next()))
                continue
            if self.is_op("["):
                p.append(P(self.next()))
                while True:
                    lo = self.expr()
                    p += lo.p
                    p.append(P(self.expect_op(":", " between the bounds")))
                    hi = self.expr()
                    p += self.minus_one(hi)
                    if self.is_op(","):
                        p.append(P(self.next()))
                        continue
                    break
                p.append(P(self.expect_op("]", " to close the bounds")))
                if self.is_op(","):
                    p.append(P(self.next()))
                    continue
                return p
            self.fail(f"'[' or ',' expected, found {self.tok.show()}")

    @staticmethod
    def minus_one(hi):
        line = hi.p[0][1]
        q = [x[0] for x in hi.p]
        if len(q) == 1 and q[0].isdigit():
            return [S(str(int(q[0]) - 1), line)]
        if len(q) == 2 and q[0] in "+-" and q[1].isdigit():
            return [S(str((-1 if q[0] == "-" else 1) * int(q[1]) - 1), line)]
        if len(hi.p) == 1:
            return hi.p + [S("-", line), S("1")]
        return [S("(", line)] + hi.p + [S(")"), S("-"), S("1")]

    def proc_decl(self):
        p = [P(self.next())]            # 'procedure'
        name = self.ident("a procedure name")
        p.append(P(name))
        formals = []
        if self.is_op("("):
            p.append(P(self.next()))
            while True:
                f = self.ident("a parameter name")
                formals.append(f.text)
                p.append(P(f))
                if self.is_op(","):
                    p.append(P(self.next()))
                    continue
                dl = self.delim_len()
                if dl:
                    ln = self.tok.line
                    for _ in range(dl):
                        self.next()
                    p.append(S(",", ln))
                    continue
                break
            p.append(P(self.expect_op(")", " to close the parameter list")))
        semi = self.expect_op(";", " after the heading")
        p.append(P(semi))
        byname, bn_line = [], None
        if self.is_kw("value"):
            kw = self.next()
            bn_line = kw.line
            while True:
                b = self.ident("a parameter name")
                if b.text not in formals:
                    raise VelmError(b.line, f"'{b.text}' is not a parameter of this procedure")
                byname.append(b)
                if self.is_op(","):
                    self.next()
                    continue
                break
            self.expect_op(";", " after the by-name list")
        specs, simple = [], set()
        while self.tok.kind == "kw" and self.tok.out in ("string", "integer", "real", "Boolean", "array",
                                                         "label", "switch", "procedure"):
            sp = []
            kinds = []
            while self.tok.kind == "kw" and self.tok.out in ("string", "integer", "real", "Boolean", "array",
                                                             "label", "switch", "procedure"):
                kinds.append(self.tok.out)
                sp.append(P(self.next()))
            is_simple = len(kinds) == 1 and kinds[0] in TYPES
            names = []
            while True:
                x = self.ident("a parameter name")
                names.append(x)
                sp.append(P(x))
                if self.is_op(","):
                    sp.append(P(self.next()))
                    continue
                break
            sp.append(P(self.expect_op(";", " after the specification")))
            if is_simple:
                simple.update(x.text for x in names)
            specs += sp
        for b in byname:
            if b.text not in simple:
                raise VelmError(b.line, f"'{b.text}' is not a parameter of simple type; "
                                        "only parameters of simple type may stand in the by-name list")
        byvalue = [f for f in formals if f in simple and f not in {b.text for b in byname}]
        if byvalue:
            ln = bn_line or semi.line
            vp = [S("value", ln)]
            for k, f in enumerate(byvalue):
                vp.append(S(f))
                if k < len(byvalue) - 1:
                    vp.append(S(","))
            vp.append(S(";"))
            p += vp
        p += specs
        p += self.statement()
        return p

    # ---- statements
    def statement(self):
        p = []
        while self.tok.kind in ("id", "num") and self.is_op(":", self.peek()):
            p.append(P(self.next()))
            p.append(P(self.next()))
        return p + self.unlabelled()

    def block(self):
        p = [P(self.expect_kw("begin"))]
        while self.starts_decl():
            p += self.declaration()
            p.append(P(self.expect_op(";", " after a declaration")))
        while True:
            p += self.statement()
            if self.is_op(";"):
                p.append(P(self.next()))
                continue
            if self.is_kw("end"):
                p.append(P(self.next()))
                return p
            if self.tok.kind == "eof":
                self.fail("the 'nelo' that closes the block is missing")
            self.fail(f"';' or '{W['end']}' expected, found {self.tok.show()}")

    def variable(self):
        t = self.ident("a variable")
        p = [P(t)]
        if self.is_op("["):
            p.append(P(self.next()))
            p += self.subscripts()
            p.append(P(self.expect_op("]", " to close the subscripts")))
        return p

    def unlabelled(self):
        t = self.tok
        if t.kind == "kw":
            a = t.out
            if a == "begin":
                return self.block()
            if a == "if":
                self.next()
                c = self.expr()
                d = self.expect_kw("then")
                s1 = self.statement()
                p = [P(t)] + c.p + [P(d)] + s1
                if self.is_kw("else"):
                    p.append(P(self.next()))
                    p += self.statement()
                return p
            if a == "for":
                return self.for_stmt()
            if a == "goto":
                self.next()
                return [P(t)] + self.expr().p
            if a in ("end", "else"):
                return []
            self.fail(f"a statement expected, found {t.show()}")
        if t.kind == "id":
            if self.is_op("[", self.peek()) or self.is_op(":=", self.peek()):
                p = self.variable()
                if not self.is_op(":="):
                    self.fail(f"':=' expected, found {self.tok.show()}")
                while self.is_op(":="):
                    p.append(P(self.next()))
                    if self.tok.kind == "id":
                        save = self.i
                        v = self.variable()
                        if self.is_op(":="):
                            p += v
                            continue
                        self.i = save
                    p += self.expr().p
                return p
            self.next()
            p = [P(t)]
            if self.is_op("("):
                p.append(P(self.next()))
                p += self.actuals()
                p.append(P(self.next()))
            return p
        if t.kind == "eof" or (t.kind == "op" and t.text == ";"):
            return []
        self.fail(f"a statement expected, found {t.show()}")

    # ---- for statement (the limit of a counting loop is not reached)
    def for_stmt(self):
        kw = self.next()
        v = self.variable()
        self.expect_op(":=", " after the controlled variable")
        elems = []
        while True:
            a = self.expr()
            if self.is_kw("step"):
                self.next()
                s = self.arith()
                self.expect_kw("until")
                b = self.arith()
                elems.append(("step", a, s, b))
            elif self.is_kw("while"):
                self.next()
                elems.append(("while", a, self.expr()))
            else:
                elems.append(("val", a))
            if self.is_op(","):
                self.next()
                continue
            break
        self.expect_kw("do")
        body = self.statement()
        ln = kw.line
        S0 = lambda x: S(x, 0)  # noqa: E731
        if not any(e[0] == "step" for e in elems):
            lst = []
            for k, e in enumerate(elems):
                if k:
                    lst.append(S0(","))
                lst += e[1].p
                if e[0] == "while":
                    lst += [S0("while")] + e[2].p
            return [S("for", ln)] + v + [S0(":=")] + lst + [S0("do")] + body

        def lit_sign(s):
            q = [x[0] for x in s.p]
            if len(q) == 1 and re.match(r"[\d.#]", q[0]):
                return 1
            if len(q) == 2 and q[0] in "+-" and re.match(r"[\d.#]", q[1]):
                return -1 if q[0] == "-" else 1
            return 0

        def cond(vp, s, b, sg):
            bp = self.wrap(b)
            if sg:
                return vp + [S0("<" if sg > 0 else ">")] + bp
            sp = self.wrap(s)
            return [S0("("), S0("if")] + sp + [S0(">"), S0("0"), S0("then")] + vp + [S0("<")] + bp + \
                   [S0("else")] + vp + [S0(">")] + bp + [S0(")")]

        vtxt = {x[0] for x in v}
        used = set()
        for e in elems:
            if e[0] == "step":
                for nd in e[1:]:
                    used |= {x[0] for x in nd.p}
        e0 = elems[0]
        atom = lambda a: len(a.p) == 1 or (len(a.p) == 2 and a.p[0][0] in "+-")  # noqa: E731
        if len(elems) == 1 and e0[0] == "step" and atom(e0[1]) and len(v) == 1 and not (vtxt & used):
            _, a, s, b = e0
            sg = lit_sign(s)
            c0 = cond(a.p, s, b, sg)
            c1 = cond(v, s, b, sg)
            first = [S("begin", ln), S0("if")] + c0 + [S0("then"), S0("for")] + v + [S0(":=")] + a.p + \
                    [S0(","), ] + v + [S0("+")] + self.wrap(s) + [S0("while")] + c1 + [S0("do")] + body + [S0("end")]
            return first
        self.n += 1
        k = self.n
        step_ids = [x for x, e in enumerate(elems) if e[0] == "step"]
        decl = [S("begin", ln), S0("Boolean")] + sum(([S0(","), S0(f"qxp{k}x{x}")] if j else [S0(f"qxp{k}x{x}")]
                                                     for j, x in enumerate(step_ids)), []) + [S0(";")]
        init = []
        for x in step_ids:
            decl += [S0("Boolean"), S0("procedure"), S0(f"qxc{k}x{x}"), S0("("), S0("c"), S0(")"), S0(";"),
                     S0("Boolean"), S0("c"), S0(";"), S0("begin"), S0(f"qxp{k}x{x}"), S0(":="), S0("false"), S0(";"),
                     S0(f"qxc{k}x{x}"), S0(":="), S0("c"), S0("end"), S0(";")]
            init += [S0(f"qxp{k}x{x}"), S0(":="), S0("true"), S0(";")]
        lst = []
        for j, e in enumerate(elems):
            if j:
                lst.append(S0(","))
            if e[0] == "step":
                _, a, s, b = e
                sg = lit_sign(s)
                lst += [S0("("), S0("if"), S0(f"qxp{k}x{j}"), S0("then")] + a.p + [S0("else")] + v + [S0("+")] + \
                       self.wrap(s) + [S0(")"), S0("while"), S0(f"qxc{k}x{j}"), S0("(")] + cond(v, s, b, sg) + [S0(")")]
            else:
                lst += e[1].p
                if e[0] == "while":
                    lst += [S0("while")] + e[2].p
        return decl + init + [S0("for")] + v + [S0(":=")] + lst + [S0("do")] + body + [S0("end")]

    # ---- program
    def program(self):
        p = self.statement()
        if self.is_op(";"):
            self.next()
        if self.tok.kind != "eof":
            self.fail(f"unexpected text after the end of the program: {self.tok.show()}")
        if not p:
            raise VelmError(1, "the program is empty")
        return p


def render(pieces):
    out, cur, parts = [], 1, []
    for text, line in pieces:
        if line > cur:
            parts.append("\n" * (line - cur))
            cur = line
        parts.append(text + " ")
    return re.sub(r" +\n", "\n", "".join(parts)).rstrip() + "\n"


def to_algol(src):
    """Velm program -> (ALGOL 60 text or None, error text or None, {leaked ALGOL word: count})."""
    leaks = {}
    try:
        toks, leaks = lex(src)
        pieces = Parser(toks).program()
        return render(pieces), None, leaks
    except VelmError as e:
        return None, str(e), leaks
    except RecursionError:
        return None, "line 1: the program is nested too deeply", leaks


def to_algol_fragment(src, kind):
    """Test helper: translate an expression ('expr') or declaration list; returns text."""
    toks, _ = lex(src)
    ps = Parser(toks)
    if kind == "expr":
        r = ps.expr().p
    elif kind == "decl":
        r = ps.declaration()
    else:
        r = ps.statement()
    if ps.tok.kind != "eof":
        raise VelmError(ps.tok.line, f"unexpected text: {ps.tok.show()}")
    return render(r)


# ----------------------------------------------------------------------------- messages
QUOTED = re.compile(r"'([^'\n]*)'")
LIB_WORD = re.compile(r"\b(" + "|".join(LIBRARY) + r")\b")


def to_velm_messages(text):
    """Translator / compiler / runtime messages about the translated program -> messages about the Velm program."""
    def quoted(m):
        t = "goto" if m.group(1) == "go to" else m.group(1)
        if t in KEYWORDS:
            return f"'{KEYWORDS[t]}'"
        if t in LIBRARY:
            return f"'{LIBRARY[t]}'"
        return m.group(0)
    text = QUOTED.sub(quoted, text)
    text = LIB_WORD.sub(lambda m: LIBRARY[m.group(1)], text)
    text = re.sub(r"\b" + MANGLE + r"(?=[A-Za-z])", "", text)
    text = re.sub(r"\bp(\d+)x(\d+)\b", r"loop\1", text)
    text = re.sub(r"\.alg\b", ".velm", text)
    text = re.sub(r"alglib", "velmlib", text)
    text = re.sub(r"(?i)\balgol(\s*60)?\b", LANG, text)
    text = re.sub(r"(?i)\b(gnu\s+)?marst\b", "translator", text)
    return text


def sanitize(text):
    """Last guard for anything sent to the model: no ALGOL or MARST names. Returns (text, n replaced)."""
    n = 0

    def count(repl):
        def f(m):
            nonlocal n
            n += 1
            return repl
        return f
    text = re.sub(r"```\s*algol(\s*60)?", count("```" + FENCE_LABEL), text, flags=re.I)
    text = re.sub(r"(?i)\balgol(\s*60)?\b", count(LANG), text)
    text = re.sub(r"(?i)\b(gnu\s+)?marst\b", count("translator"), text)
    return text, n


def extract_code(text, fence=re.compile(r"```[ \t]*([A-Za-z0-9_+-]*)[ \t]*\n(.*?)```", re.S)):
    """The longest fenced block with a block bracket (ALGOL's 'begin' accepted too, so it fails in the
    translator instead of counting as 'no code')."""
    text = re.sub(r"<think>.*?</think>", "", text, flags=re.S)
    BEGIN, END = W["begin"], W["end"]
    opener = rf"\b({BEGIN}|begin)\b"
    blocks = [b for _, b in fence.findall(text) if re.search(opener, b)]
    if blocks:
        return max(blocks, key=len).strip() + "\n"
    m = re.search(opener + rf".*\b({END}|end)\b", text, re.S)
    return (m.group(0) + "\n") if m else None


def main():
    if len(sys.argv) < 3 or sys.argv[1] not in ("toalgol", "tovelm"):
        print("usage: velm.py toalgol FILE | tovelm FILE")
        return 2
    src = open(sys.argv[2], encoding="utf-8").read()
    if sys.argv[1] == "toalgol":
        out, err, leaks = to_algol(src)
        if err:
            print(err, file=sys.stderr)
            return 1
        print(out, end="")
        print(f"leaks: {leaks}", file=sys.stderr)
        return 0
    return 2


if __name__ == "__main__":
    sys.exit(main())
