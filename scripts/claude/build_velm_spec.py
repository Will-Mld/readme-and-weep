#!/usr/bin/env python3
"""Builds spec/velm/rr_full.txt and spec/velm/impl_notes.md for Velm from the repo's spec/rr_full.txt.
usage: build_spec.py SOURCE_RR_FULL OUTDIR
Steps: history removed (as for Tarn), names removed, bold words -> Velm words, then the section rewrites
for the four rules (RULE_EDITS)."""
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import velm as V  # noqa: E402

KEYWORDS, LIBRARY, LANG = V.KEYWORDS, V.LIBRARY, V.LANG
BOLD = re.compile(r"\*\*([^*\n]+?)\*\*")
KW_LONGEST_FIRST = sorted(KEYWORDS, key=len, reverse=True)


def split_keywords(s):
    out, i = [], 0
    while i < len(s):
        for k in KW_LONGEST_FIRST:
            if s.startswith(k, i):
                out.append(k)
                i += len(k)
                break
        else:
            return out, s[i:]
    return out, ""


def bold_to_velm(m):
    span = m.group(1)
    words, rest = [], ""
    for i, piece in enumerate(span.split()):
        ws, r = split_keywords(piece)
        words += ws
        if r:
            rest = " ".join([r] + span.split()[i + 1:])
            break
    if not words:
        return m.group(0)
    if rest and not rest[0].isdigit():
        return m.group(0)
    out = "**" + " ".join(KEYWORDS[w] for w in words) + "**"
    return out + (" **" + rest + "**" if rest else "")


EDITS = [
    ("The introduction contains an account of the preparatory work leading up to the final conference, "
     "where the language was defined. In addition the notions reference language, publication language, "
     "and hardware representations are explained.",
     "The introduction explains the notions reference language, publication language, and hardware "
     "representations."),
    ("As with the preliminary Algol report, three different levels", "Three different levels"),
    ("The main publications of the Algol language itself", "The main publications of the language itself"),
    ("metalinguistic formulae (1).\n\n(1)\n\nCf. J. W. Backus, The syntax and semantics of the proposed "
     "international algebraic language of the Zuerich ACM-GRAMM conference. ICIP Paris, June 1960.\n".replace("1960", "1959"),
     "metalinguistic formulae.\n"),
    (" It has no relation to the do of the preliminary report, which is not included in Algol60.", ""),
    ("is an Algol 60 statement", f"is a {LANG} statement"),
    ("the international algorithmic language Algol 60", f"the algorithmic language {LANG}"),
    ("**3.3.6. Arithmetics of **real** quantities.**",
     "**3.3.6. Arithmetics of " + KEYWORDS["real"] + " quantities.**"),
]
FORBIDDEN = re.compile(r"(?i)algol|naur|backus|wittgenstein|zuerich|z[uü]rich|ifip|revised report|"
                       r"modified report|marst|outinteger|outreal|outstring|\bgo to\b")


def cut(text, start, end, new):
    """replace text[start .. end) (start and end each found exactly once) by new"""
    assert text.count(start) == 1, f"anchor not unique: {start[:50]!r} ({text.count(start)})"
    i = text.index(start)
    j = text.index(end, i + len(start)) if end else len(text)
    return text[:i] + new + text[j:]


def sub1(text, old, new):
    assert text.count(old) == 1, f"edit not found exactly once: {old[:60]!r} ({text.count(old)})"
    return text.replace(old, new)


# ---------------------------------------------------------------------------------- the four rules
def rule_edits(t):
    # ---- 3.1.4.2 subscripts and bounds
    t = sub1(t, "is within the subscript bounds of the array (cf. section 5.2. Array declarations)",
             "is not smaller than the lower bound and is smaller than the upper bound of its subscript position "
             "(cf. section 5.2. Array declarations)")
    # ---- 3.3.1 syntax
    t = cut(t, "<adding operator> ::= + | -\n", "<if clause> ::= **if**",
            "<adding operator> ::= + | -\n\n<operator> ::= + | - | × | / | ÷ | ↑\n\n"
            "<primary> ::= <unsigned number> | <variable> |\n        <function designator> | ( <arithmetic expression> )\n\n"
            "<sequence> ::= <primary> | <primary> <operator> <sequence>\n\n"
            "<simple arithmetic expression> ::= <sequence> |\n        <adding operator> <primary> |\n"
            "        <adding operator> <primary> <operator> <sequence>\n\n")
    # ---- 3.3.2 examples
    t = cut(t, "Factors:\n", " Simple arithmetic expressions:",
            "Sequences:\n\n```\n\nomega\nsum↑cos(y+z×3)\n7.394₁₀-8↑w[i+2,8]↑(a-3/y+vu↑8)\n"
            "omega×sum↑cos(y+z×3)/7.394₁₀-8↑w[i+2,8]↑(a-3/y+vu↑8)\n\n```\n\n")
    t = sub1(t, "**if** a<0 **then** U+V **elseif** a×b>17 **then** U/V **elseif** k≠y **then**\n        V/U **else** 0",
             "**if** a<0 **then** U+V **else** **if** a×b>17 **then** U/V **else** **if** k≠y **then**\n        V/U **else** 0")
    t = sub1(t, "**if** a<0 **then** A/B **elseif** b=0 **then** B/A **else** z",
             "**if** a<0 **then** A/B **else** **if** b=0 **then** B/A **else** z")
    # ---- 3.3.4.2 division, 3.3.4.3 exponentiation
    t = cut(t, "3.3.4.2. The operations", "The operator / is defined for all four",
            "3.3.4.2. The operations <primary> / <sequence> and <primary> ÷ <sequence> both denote division, "
            "the value of the primary being divided by the value of the sequence. Thus for example\n\n```\n\n"
            "a/b×7/(p-q)×v/s\n\n```\n\nmeans\n\n```\n\na/(b×(7/((p-q)×(v/s))))\n\n```\n\n")
    t = cut(t, "3.3.4.3. The operation", "Writing i for a number of",
            "3.3.4.3. The operation <primary> ↑ <sequence> denotes exponentiation, where the primary is the base "
            "and the sequence is the exponent. Thus for example\n\n```\n\n2 ↑ n ↑ k  means  2↑(n↑k)\n\n```\n\n"
            " while\n\n```\n\n(2 ↑ n) ↑ k  means  (2↑n)↑k\n\n```\n\n")
    # ---- 3.3.5 order of operations
    t = cut(t, "**3.3.5. Precedence of operators.**", "**3.3.6. Arithmetics of",
            "**3.3.5. Order of operations.** The operators +, -, ×, /, ÷ and ↑ all have the same rank. According "
            "to the syntax given in section 3.3.1 the sequence of operations within a simple arithmetic expression "
            "is from right to left, with the following additional rules:\n\n"
            "3.3.5.1. In a sequence P1 o1 P2 o2 ... Pn, where the P are primaries and the o are operators, the "
            "operator o1 is applied to the value of P1 and the value of the sequence P2 o2 ... Pn. Thus for example\n\n"
            "```\n\na-b-c      means  a-(b-c)\n2×3+4      means  2×(3+4)\na+b×c↑d    means  a+(b×(c↑d))\n\n```\n\n"
            "so that 2×3+4 has the value 14 and 10-3-2 has the value 9.\n\n"
            "3.3.5.2. An adding operator standing in front of a simple arithmetic expression belongs to the first "
            "primary only. Thus\n\n```\n\n-a×b+c    means  (-a)×(b+c)\n-2↑2       means  (-2)↑2\n\n```\n\n"
            "3.3.5.3. The expression between a left parenthesis and the matching right parenthesis is evaluated "
            "by itself and this value is used in subsequent calculations. Consequently the desired order of "
            "execution of operations within an expression can always be arranged by appropriate positioning of "
            "parentheses.\n\n")
    # ---- 4.1.2 examples
    t = sub1(t, "**for** y:=1 **step** 1 **until** n **do** x:=x+A[y];", "**for** y:=1 **step** 1 **until** n+1 **do** x:=x+A[y];")
    t = sub1(t, "**thengoto** STOP **elseif** x>w-2 **thengoto** S;", "**then** **goto** STOP **else** **if** x>w-2 **then** **goto** S;")
    t = sub1(t, "**until** m **dofor** k:=i+1 **step** 1 **until** m **dobegin**",
             "**until** m+1 **do** **for** k:=i+1 **step** 1 **until** m+1 **do** **begin**")
    # ---- 4.6.4.2 step-until element
    t = sub1(t, "L1:  **if** (V-C)×sign(B) > 0 **thengoto**", "L1:  **if** (V-C)×sign(B) ≥ 0 **then** **goto**")
    t = sub1(t, "to the next statement in the program.\n\n**4.6.4.3.",
             "to the next statement in the program. The statement S is thus executed for a value of V only if V has "
             "not yet reached C, that is, as long as V<C when B is positive and as long as V>C when B is negative.\n\n"
             "**4.6.4.3.")
    # ---- 4.7.3 call by value / call by name
    t = cut(t, "**4.7.3.1. Value assignment (call by value).**", "**4.7.3.3. Body replacement",
            "**4.7.3.1. Value assignment (call by value).** All formal parameters which are specified as **integer**, "
            "**real** or **Boolean** (cf. section 5.4.5) and which are not quoted in the by-name list of the "
            "procedure declaration heading are assigned the values (cf. section 2.8. Values and types) of the "
            "corresponding actual parameters, these assignments being considered as performed explicitly before "
            "entering the procedure body. The effect is as though an additional block embracing the procedure body "
            "were created in which these assignments were made to variables local to this fictitious block with "
            "types as given in the corresponding specifications (cf. section 5.4.5). As a consequence, variables "
            "called by value are to be considered as nonlocal to the body of the procedure, but local to the "
            "fictitious block (cf. section 5.4.3).\n\n"
            "**4.7.3.2. Name replacement (call by name).** Any formal parameter quoted in the by-name list, and any "
            "formal parameter which is specified with one of the symbols **array**, **procedure**, **label**, "
            "**switch** or **string** or is not specified at all, is replaced, throughout the procedure body, by the "
            "corresponding actual parameter, after enclosing this latter in parentheses wherever syntactically "
            "possible. Possible conflicts between identifiers inserted through this process and other identifiers "
            "already present within the procedure body will be avoided by suitable systematic changes of the formal "
            "or local identifiers involved.\n\n")
    t = sub1(t, "and which is not called by value can only correspond to an actual parameter which is a variable",
             "and which is quoted in the by-name list can only correspond to an actual parameter which is a variable")
    t = sub1(t, " In addition if the formal parameter is called by value the local array created during the call "
                "will have the same subscript bounds as the actual array.", "")
    t = sub1(t, "4.7.5.4. A formal parameter which is called by value cannot in general",
             "4.7.5.4. A formal parameter of simple type which is not quoted in the by-name list cannot in general")
    # ---- 5.2 array declarations
    t = sub1(t, "The bound pair list gives the bounds of all subscripts taken in order from left to right.",
             "The bound pair list gives the bounds of all subscripts taken in order from left to right. In a bound "
             "pair l : u the subscript takes the integer values from l up to, but not including, u. Thus the array "
             "declared by **array** a[1:5] has the elements a[1], a[2], a[3], a[4], and **array** b[0:2, 3:5] has the "
             "elements b[i,j] for i = 0, 1 and j = 3, 4.")
    t = sub1(t, "5.2.4.3. An array identifier id defined only when the values of all upper subscript bounds are "
                "not smaller than those of the corresponding lower bounds.",
             "5.2.4.3. An array identifier is defined only when the values of all upper subscript bounds are "
             "greater than those of the corresponding lower bounds.")
    t = sub1(t, "have subscripts within the most recently calculated subscript bounds",
             "have subscripts not smaller than the most recently calculated lower bounds and smaller than the "
             "corresponding upper bounds")
    # ---- 5.4.1 syntax
    t = sub1(t, "<value part> ::= **value** <identifier list> ; |", "<by-name part> ::= **value** <identifier list> ; |")
    t = sub1(t, "<value part> <specification part>", "<by-name part> <specification part>")
    # ---- 5.4.2 examples
    t = cut(t, "**procedure** Spur (a) Order: (n); **value** n;", "```\n\n**5.4.3. Semantics.**", EX_5_4_2)
    # ---- 5.4.5
    t = cut(t, "**5.4.5. Specifications.**", "**5.4.6.",
            "**5.4.5. Specifications.** In the heading a specification part, giving information about the kinds and "
            "types of the formal parameters by means of an obvious notation, may be included. In this part no formal "
            "parameter may occur more than once. A formal parameter is called by value (cf. section 4.7.3.1) if it is "
            "specified as **integer**, **real** or **Boolean** and is not quoted in the by-name list. The formal "
            "parameters quoted in the by-name list must be specified as **integer**, **real** or **Boolean**. "
            "Specifications of the other formal parameters may be omitted.\n\n")
    # ---- examples at the end
    t = cut(t, "**procedure** euler (fct,sum,eps,tim);", "### Example 2 (1)", EX_EULER)
    t = cut(t, "**procedure** RK (x,y,n,FKT,eps,eta,xE,yE,fi);", None, EX_RK)
    return t


EX_5_4_2 = """**procedure** Spur (a) Order: (n) Result: (s); **value** s;
**array** a; **integer** n; **real** s;
**begin** **integer** k;
s:=0;
**for** k:=1 **step** 1 **until** n+1 **do** s:=s+a[k,k]
**end**

**procedure** Transpose (a) Order: (n);
**array** a; **integer** n;
**begin** **real** w; **integer** i, k;
**for** i := 1 **step** 1 **until** n+1 **do**
**for** k := 1+i **step** 1 **until** n+1 **do**
**begin** w:=a[i,k];
                a[i,k]:=a[k,i];
                a[k,i]:=w
        **end**
**end** Transpose

**integer** **procedure** Step (u); **real** u;
Step:=**if** 0≤u∧u≤1 **then** 1 **else** 0

**procedure** Absmax (a) Size: (n, m) Result: (y) Subscripts: (i, k); **value** y, i, k;
**comment** The absolute greatest element of the matrix a, of size n by m
is transferred to y, and the subscripts of this element to i and k;
**array** a; **integer** n, m, i, k; **real** y;
**begin** **integer** p, q;
y := 0;
**for** p:=1 **step** 1 **until** n+1 **do**
**for** q:=1 **step** 1 **until** m+1 **do**
**if** abs(a[p,q])>y **then** **begin** y:=abs(a[p,q]);
    i:=p; k:=q **end**
**end** Absmax

**procedure** Innerproduct (a, b) Order: (k, p) Result: (y); **value** p, y, a, b;
**integer** k, p; **real** y, a, b;
**begin** **real** s;
s:=0;
**for** p:=1 **step** 1 **until** k+1 **do** s:=s+a×b;
y:=s
**end** Innerproduct

"""

EX_EULER = """**procedure** euler (fct,sum,eps,tim); **value** sum; **integer** tim;
**real** **procedure** fct; **real** sum,eps;
**comment** euler computes the sum of fct(i) for i from zero up to
infinity by means of a suitably refined euler transformation. The
summation is stopped as soon as tim times in succession the absolute
value of the terms of the transformed series are found to be less than
eps. Hence, one should provide a function fct with one integer argument,
an upper bound eps, and an integer tim. The output is the sum sum. euler
is particularly efficient in the case of a slowly convergent or
divergent alternating series;
**begin** **integer** i,k,n,t; **array** m[0:16]; **real** mn,mp,ds;
i:=n:=t:=0; m[0]:=fct(0); sum:=m[0]/2;
nextterm: i:=i+1; mn:=fct(i);
        **for** k:=0 **step** 1 **until** n+1 **do** **begin** mp:=(mn+m[k])/2; m[k]:=mn;
                mn:=mp **end** means;
        **if** (abs(mn)<abs(m[n])) ∧ (n<15) **then** **begin** ds:=mn/2; n:=n+1; m[n]:=mn **end** accept
        **else** ds:=mn;
        sum:=sum+ds;
        **if** abs(ds)<eps **then** t:=t+1 **else** t:=0;
        **if** t<tim **then** **goto** nextterm
**end** euler

```

"""

EX_RK = """**procedure** RK (x,y0,n,FKT,eps,eta,xE,yE,fi); **integer** n;
**Boolean** fi; **real** x,eps,eta,xE; **array** y0,yE; **procedure** FKT;
**comment** RK integrates the system y'k=fk(x,y1,y2,...,yn)(k=1,2,...n)
of differential equations with the method of Runge-Kutta with automatic
search for appropriate length of integration step. Parameters are: The
initial values x and y0[k] for x and the unknown functions yk(x). The
order n of the system. The procedure FKT(x,y,n,z) which represents the
system to be integrated, i.e. the set of functions fk. The tolerance values eps
and eta which govern the accuracy of the numerical integration. The end
of the integration interval xE. The output parameter yE which represents
the solution x=xE. The Boolean variable fi, which must always be given
the value **true** for an isolated or first entry into RK. If however the functions
y must be available at several meshpoints x0,x1,...,xn, then the procedure
must be called repeatedly (with x=xk, xE=x(k+1), for k=0,1,...,n-1)
and then the later calls may occur with fi=**false** which saves computing
time. The input parameters of FKT must be x,y,z,n, the output parameter z
represents the set of derivatives z[k]=fk(x,y[1],y[2],...,y[n]) for x and
the actual y's. A procedure comp enters as a non-local identifier;

**begin** **array** z,y,y1,y2,y3[1:n+1]; **real** x1,x2,x3,H; **Boolean** out;
    **integer** k,j; **own** **real** s,Hs;
    **procedure** RK1ST (x,y,h,xe,ye); **value** xe; **real** x,h,xe; **array** y,ye;
        **comment** RK1ST integrates one single Runge-Kutta step with
        initial values x, y[k] which yields the output parameters xe=x+h
        and ye[k], the latter being the solution at xe.  Important: the
        parameters n, FKT, z enter RK1ST as nonlocal entities;
        **begin** **array** w[1:n+1], a[1:6]; **integer** k,j;
            a[1]:=a[2]:=a[5]:=h/2; a[3]:=a[4]:=h;
            xe:=x;
            **for** k:=1 **step** 1 **until** n+1 **do** ye[k]:=w[k]:=y[k];
            **for** j:=1 **step** 1 **until** 5 **do** **begin**
                    FKT(xe,w,n,z);
                    xe:=x+a[j];
                    **for** k:=1 **step** 1 **until** n+1 **do** **begin**
                        w[k]:=y[k]+a[j]×z[k];
                        ye[k]:=ye[k]+a[j+1]×z[k]/3
                    **end** k
                **end** j
        **end** RK1ST;

    **comment** Begin of program;

    **for** k:=1 **step** 1 **until** n+1 **do** y[k]:=y0[k];
    **if** fi **then** **begin** H:=xE-x; s:=0 **end** **else** H:=Hs;
    out:=**false**;

AA: **if** (x+(2.01×H)-xE>0) ≡ (H>0) **then** **begin** Hs:=H; out:=**true**; H:=(xE-x)/2 **end** if;
    RK1ST (x,y,2×H,x1,y1);

BB: RK1ST (x,y,H,x2,y2); RK1ST (x2,y2,H,x3,y3);
    **for** k:=1 **step** 1 **until** n+1 **do** **if** comp (y1[k],y3[k],eta)>eps **then** **goto** CC;
    **comment** comp(a,b,c) is a function designator, the value of
    which is the absolute value of the difference of the mantissae of a
    and b, after the exponents of these quantities have been made equal
    to the largest of the exponents of the originally given parameters
    a, b, c;
    x:=x3; **if** out **then** **goto** DD;
    **for** k:=1 **step** 1 **until** n+1 **do** y[k]:=y3[k];
    **if** s=5 **then** **begin** s:=0; H:=2×H **end** if;
    s:=s+1; **goto** AA;

CC: H:=0.5×H; out:=**false**; x1:=x2;
    **for** k:=1 **step** 1 **until** n+1 **do** y1[k]:=y2[k];
    **goto** BB;

DD: **for** k:=1 **step** 1 **until** n+1 **do** yE[k]:=y3[k]
**end** RK

```
"""


def build_report(text):
    for old, new in EDITS:
        text = sub1(text, old, new)
    start = text.index("## Introduction")
    stop = text.index("Three different levels")
    text = text[:start] + "## Introduction\n\n" + text[stop:]
    text, n = re.subn(r"```\s*```\s*\n\s*Was sich.*?Ludwig Wittgenstein\n", "", text, flags=re.S)
    assert n == 1, "epigraph not found"
    text = rule_edits(text)
    text = re.sub(r"\bAlgol( ?60)?\b", LANG, text)
    text = re.sub(r"\bgo to\b", KEYWORDS["goto"], text)
    text = re.sub(r"\bGo to\b", KEYWORDS["goto"].capitalize(), text)
    text = BOLD.sub(bold_to_velm, text)
    bad = sorted(set(FORBIDDEN.findall(text)))
    assert not bad, f"names left in the report: {bad}"
    return text


NOTES = """# {lang} translator: implementation notes

The {lang} translator translates a {lang} program to C, which is then compiled and run. A program is a single plain ASCII text file. The program's standard output is what counts.

## Language level

The translator implements a 1976 revision of the report above: the report with an official supplement applied. Differences from the report that the translator enforces:

- Every formal parameter of a procedure must be specified in the procedure heading's specification part.
- Labels must be identifiers; unsigned integers cannot be used as labels.
- The bounds of an own array (an array declared with `{own}`) must be constants.
- The source file must end with a newline character.

## How the basic symbols are typed

Basic symbols that are words (printed in bold in the report, e.g. **{begin}**) are typed as lowercase words: {words}. A word is recognized as a basic symbol only if no letter or digit immediately precedes or follows it. These words cannot be used as identifiers.

Letters are case-sensitive: `abc` and `ABC` are different identifiers. Spaces and line breaks are not significant, except inside strings.

The other symbols of the report are typed as follows:

| Report | Typed as |
|---|---|
| × | `*` |
| ÷ | `%` |
| ↑ | `^` (or `**`) |
| ≤ | `<=` |
| ≥ | `>=` |
| ≠ | `!=` |
| ≡ | `==` |
| ⊃ | `->` |
| ∨ | `\\|` |
| ∧ | `&` |
| ¬ | `!` |
| ₁₀ | `#` |
| string quotes ‘ ’ | `"` and `"` |

All other symbols (`+ - / < = > , . : ; := ( ) [ ]`) are typed as they appear in the report. Inside strings, C-style escape sequences are used: `\\n` (new line), `\\t` (tab), `\\"` and `\\\\`.

## Standard procedures

Available without declaration: the standard functions of the report (`abs`, `sign`, `sqrt`, `sin`, `cos`, `arctan`, `ln`, `exp`, `entier`), plus `iabs` (absolute value of an integer).

Input and output use channel numbers: channel 0 is standard input, channel 1 is standard output.

- `{outinteger}(channel, i)`: writes the value of the integer expression i, followed by a space.
- `{outreal}(channel, x)`: writes the value of the real expression x (up to 12 significant digits), followed by a space.
- `{outstring}(channel, s)`: writes the string s (for a line break, write a string containing `\\n`).
- `{outchar}(channel, s, i)`: writes the i-th character of the string s.
- `{outterminator}(channel)`: writes a space.
- `{ininteger}(channel, i)`, `{inreal}(channel, x)`: read a number from the channel and assign it to the variable i or x.
- `{inchar}(channel, s, i)`: reads one character and assigns to i its position in the string s (0 if it does not occur in s).
- `length(s)`: the number of characters in the string s.
- `stop`: terminates the program.
- `fault(s, x)`: writes the string s and the real value x to standard error and terminates the program.
- `maxint`, `maxreal`, `minreal`, `epsilon`: the largest integer, the largest and smallest positive reals, and the machine epsilon.

Integers are 32-bit; reals are double precision.
"""
ORDER = ["begin", "end", "if", "then", "else", "for", "do", "step", "until", "while", "goto", "comment", "own",
         "integer", "real", "Boolean", "array", "switch", "procedure", "string", "label", "value", "true", "false"]


def build_notes():
    assert sorted(ORDER) == sorted(KEYWORDS)
    words = ", ".join(f"`{KEYWORDS[k]}`" for k in ORDER)
    lib = {k: LIBRARY[k] for k in LIBRARY}
    text = NOTES.format(lang=LANG, words=words, own=KEYWORDS["own"], begin=KEYWORDS["begin"], **lib)
    bad = sorted(set(FORBIDDEN.findall(text)))
    assert not bad, f"names left in the notes: {bad}"
    return text


def main():
    src, out = Path(sys.argv[1]), Path(sys.argv[2])
    out.mkdir(parents=True, exist_ok=True)
    report = build_report(src.read_text(encoding="utf-8"))
    (out / "rr_full.txt").write_text(report, encoding="utf-8")
    (out / "impl_notes.md").write_text(build_notes(), encoding="utf-8")
    print(f"wrote {out}/rr_full.txt ({len(report)} chars) and impl_notes.md")


if __name__ == "__main__":
    main()
