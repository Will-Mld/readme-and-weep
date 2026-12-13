#!/usr/bin/env python3
"""Disguised-language control (added 2026-12-12): "Tarn" is ALGOL 60 with every word symbol and the
input/output procedures renamed, and with everything that names ALGOL removed from the report and notes.

A model that already knows ALGOL 60 cannot write Tarn from memory: the words have to come from the report.
A Tarn program is translated back to ALGOL 60 token by token before MARST sees it, and MARST's messages are
translated into Tarn words. ALGOL words that a model writes anyway ("leaks") are renamed to plain identifiers
(begin -> qxbegin), as in a language where they mean nothing, and counted. Structure stays ALGOL's: blocks,
:=, call by name and the report's chapter layout are unchanged; only the vocabulary is hidden.

  python3 scripts/disguise.py build          writes spec/tarn/rr_full.txt and spec/tarn/impl_notes.md
  python3 scripts/disguise.py totarn FILE    prints an ALGOL 60 program in Tarn
  python3 scripts/disguise.py toalgol FILE   prints a Tarn program in ALGOL 60, and its leaks
"""
import collections
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SRC_SPEC = ROOT / "spec"
TARN_SPEC = ROOT / "spec" / "tarn"
LANG = "Tarn"
FENCE_LABEL = "tarn"

# ALGOL 60 word symbol -> Tarn. Neutral made-up words: no English words, no keywords of common languages.
KEYWORDS = {
    "begin": "ova", "end": "eki", "if": "zu", "then": "ba", "else": "ko", "for": "tiv", "do": "ra",
    "step": "nep", "until": "lum", "while": "dap", "goto": "fes", "comment": "vix", "own": "sul",
    "integer": "kam", "real": "dol", "Boolean": "hep", "array": "gos", "switch": "yat", "procedure": "mib",
    "string": "wun", "label": "tep", "value": "yor", "true": "jiv", "false": "kuz",
}
# MARST input/output procedures -> Tarn (the generic math functions keep their names)
LIBRARY = {
    "outinteger": "emitn", "outreal": "emitr", "outstring": "emits", "outchar": "emitc",
    "outterminator": "emitsep", "ininteger": "takn", "inreal": "takr", "inchar": "takc",
}
TO_ALGOL = {v: k for k, v in {**KEYWORDS, **LIBRARY}.items()}
ALGOL_WORDS = {k.lower() for k in KEYWORDS} | {"go", "inline"} | set(LIBRARY)   # case-insensitive
MANGLE = "qx"
BEGIN, END = KEYWORDS["begin"], KEYWORDS["end"]

TOKEN = re.compile(r'"(?:\\.|[^"\\\n])*"|[A-Za-z0-9]+')     # a string, or a run of letters and digits


# ----------------------------------------------------------------------------- programs
def to_algol(src):
    """Tarn program -> (ALGOL 60 program, {leaked ALGOL word: count}). Same lines and columns order."""
    leaks = collections.Counter()

    def sub(m):
        t = m.group(0)
        if t[0] == '"' or t[0].isdigit():
            return t
        if t in TO_ALGOL:
            return TO_ALGOL[t]
        if t.lower() in ALGOL_WORDS:
            leaks[t] += 1
            return MANGLE + t
        return t
    return TOKEN.sub(sub, src), dict(leaks)


def to_tarn(src):
    """ALGOL 60 program -> Tarn (for the reference solutions and tests)."""
    src = re.sub(r"\bgo\s+to\b", "goto", src)

    def sub(m):
        t = m.group(0)
        if t[0] == '"' or t[0].isdigit():
            return t
        if t == "boolean":
            return KEYWORDS["Boolean"]
        return KEYWORDS.get(t, LIBRARY.get(t, t))
    return TOKEN.sub(sub, src)


QUOTED = re.compile(r"'([^'\n]*)'")
LIB_WORD = re.compile(r"\b(" + "|".join(LIBRARY) + r")\b")


def to_tarn_messages(text):
    """MARST / runtime messages about the ALGOL translation -> messages about the Tarn program."""
    def quoted(m):
        t = "goto" if m.group(1) == "go to" else m.group(1)
        if t in KEYWORDS:
            return f"'{KEYWORDS[t]}'"
        if t in LIBRARY:
            return f"'{LIBRARY[t]}'"
        return m.group(0)
    text = QUOTED.sub(quoted, text)
    text = LIB_WORD.sub(lambda m: LIBRARY[m.group(1)], text)        # runtime traces: "procedure outinteger, ..."
    text = re.sub(r"\b" + MANGLE + r"(?=[A-Za-z])", "", text)       # leaked words: show what the model wrote
    text = re.sub(r"\.alg\b", ".tarn", text)
    text = re.sub(r"alglib", "tarnlib", text)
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
    """As harness.extract_code, for Tarn: the longest fenced block with a block bracket. ALGOL's 'begin' is
    accepted too, so a program written in ALGOL from memory fails in the translator instead of counting
    as 'no code'."""
    text = re.sub(r"<think>.*?</think>", "", text, flags=re.S)
    opener = rf"\b({BEGIN}|begin)\b"
    blocks = [b for _, b in fence.findall(text) if re.search(opener, b)]
    if blocks:
        return max(blocks, key=len).strip() + "\n"
    m = re.search(opener + rf".*\b({END}|end)\b", text, re.S)
    return (m.group(0) + "\n") if m else None


# ----------------------------------------------------------------------------- the report and the notes
BOLD = re.compile(r"\*\*([^*\n]+?)\*\*")
KW_LONGEST_FIRST = sorted(KEYWORDS, key=len, reverse=True)


def split_keywords(s):
    """'thenbegin' -> (['then', 'begin'], ''); stops at the first non-keyword."""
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


def bold_to_tarn(m):
    """A bold span of the report: keywords (possibly run together by the HTML conversion) -> Tarn words.
    Headings and other bold text stay as they are."""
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
    if rest and not rest[0].isdigit():          # e.g. a heading that starts with a keyword-like word
        return m.group(0)
    out = "**" + " ".join(KEYWORDS[w] for w in words) + "**"
    return out + (" **" + rest + "**" if rest else "")


EDITS = [   # (what, replacement): each must occur exactly once in the ALGOL report
    ("The introduction contains an account of the preparatory work leading up to the final conference, "
     "where the language was defined. In addition the notions reference language, publication language, "
     "and hardware representations are explained.",
     "The introduction explains the notions reference language, publication language, and hardware "
     "representations."),
    ("As with the preliminary Algol report, three different levels", "Three different levels"),
    ("The main publications of the Algol language itself", "The main publications of the language itself"),
    ("metalinguistic formulae (1).\n\n(1)\n\nCf. J. W. Backus, The syntax and semantics of the proposed "
     "international algebraic language of the Zuerich ACM-GRAMM conference. ICIP Paris, June 1959.\n",
     "metalinguistic formulae.\n"),
    (" It has no relation to the do of the preliminary report, which is not included in Algol60.", ""),
    ("is an Algol 60 statement", "is a Tarn statement"),
    ("the international algorithmic language Algol 60", "the algorithmic language Tarn"),
    ("**3.3.6. Arithmetics of **real** quantities.**",          # bold nested in a bold heading
     "**3.3.6. Arithmetics of " + KEYWORDS["real"] + " quantities.**"),
]
FORBIDDEN = re.compile(r"(?i)algol|naur|backus|wittgenstein|zuerich|z[uü]rich|ifip|revised report|"
                       r"modified report|marst|outinteger|outreal|outstring")


def build_report(text):
    for old, new in EDITS:
        assert text.count(old) == 1, f"report edit not found exactly once: {old[:60]!r}"
        text = text.replace(old, new)
    # the history of the language (conferences, authors): from the Introduction heading to the three levels
    start = text.index("## Introduction")
    stop = text.index("Three different levels")
    text = text[:start] + "## Introduction\n\n" + text[stop:]
    # the Wittgenstein epigraph, famous as the report's motto
    text, n = re.subn(r"```\s*```\s*\n\s*Was sich.*?Ludwig Wittgenstein\n", "", text, flags=re.S)
    assert n == 1, "epigraph not found"
    text = re.sub(r"\bAlgol( ?60)?\b", LANG, text)           # "additional Algol statements", "non-Algol code"
    text = BOLD.sub(bold_to_tarn, text)
    bad = sorted(set(FORBIDDEN.findall(text)))
    assert not bad, f"names left in the report: {bad}"
    return text


def leftover_keywords(text):
    """ALGOL words still visible in code blocks of the Tarn report, outside comment text (for review)."""
    hits = []
    for block in re.findall(r"```(.*?)```", text, flags=re.S):
        block = re.sub(r"\*\*" + KEYWORDS["comment"] + r"\*\*[^;]*;", "", block)   # comment text is free text
        block = re.sub(r"<[^>]*>", "", block)                                       # metalinguistic variables
        for w in re.findall(r"[A-Za-z]+", block):
            if w in KEYWORDS:
                hits.append(w)
    return collections.Counter(hits)


NOTES = """# {lang} translator: implementation notes

The {lang} translator translates a {lang} program to C, which is then compiled and run. A program is a single plain ASCII text file. The program's standard output is what counts.

## Language level

The translator implements a 1976 revision of the report above: the report with an official supplement applied. Differences from the report that the translator enforces:

- Every formal parameter of a procedure must be specified in the procedure heading's specification part, including parameters called by name.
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
    text = NOTES.format(lang=LANG, words=words, own=KEYWORDS["own"], begin=BEGIN, **LIBRARY)
    bad = sorted(set(FORBIDDEN.findall(text)))
    assert not bad, f"names left in the notes: {bad}"
    return text


def main():
    cmd = sys.argv[1] if len(sys.argv) > 1 else ""
    if cmd == "build":
        TARN_SPEC.mkdir(parents=True, exist_ok=True)
        report = build_report((SRC_SPEC / "rr_full.txt").read_text(encoding="utf-8"))
        (TARN_SPEC / "rr_full.txt").write_text(report, encoding="utf-8")
        (TARN_SPEC / "impl_notes.md").write_text(build_notes(), encoding="utf-8")
        left = leftover_keywords(report)
        print(f"wrote {TARN_SPEC}/rr_full.txt ({len(report)} chars) and impl_notes.md")
        print("ALGOL words left in code blocks (outside comments):", dict(left) or "none")
    elif cmd == "totarn":
        print(to_tarn(Path(sys.argv[2]).read_text(encoding="utf-8")), end="")
    elif cmd == "toalgol":
        alg, leaks = to_algol(Path(sys.argv[2]).read_text(encoding="utf-8"))
        print(alg, end="")
        print(f"leaks: {leaks}", file=sys.stderr)
    else:
        print(__doc__)


if __name__ == "__main__":
    main()
