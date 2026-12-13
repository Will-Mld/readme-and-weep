#!/usr/bin/env python3
"""Convert the masswerk.at HTML edition of the ALGOL 60 Revised Report to plain text.

Usage: convert_report.py report.htm out_full.txt out_noexamples.txt

- keeps everything from the Summary up to (not including) the alphabetic index;
- underlined basic symbols (<U>begin</U>) become **begin**, as bold in the printed report;
- symbol images become their Unicode characters (×, ↑, ≤, ≥, ≠, ≡, ⊃, ∧, ∨, ␣), <SUB>10</SUB> becomes ₁₀;
- the no-examples version drops every "N.N.2. Examples" subsection and the closing
  "Examples of procedure declarations" section.
"""
import html
import re
import sys
from html.parser import HTMLParser

IMG = {"TIMES": "×", "POWER": "↑", "AND": "∧", "OR": "∨", "NOTGREATER": "≤", "NOTLESS": "≥",
       "NOTEQUAL": "≠", "EQUIVALENCE": "≡", "IMPLICATION": "⊃", "BLANK": "␣"}
SUBDIGITS = str.maketrans("0123456789", "₀₁₂₃₄₅₆₇₈₉")


class Conv(HTMLParser):
    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.out, self.pre, self.sub, self.skip = [], 0, False, 0

    def handle_starttag(self, tag, attrs):
        a = dict(attrs)
        if tag in ("script", "style", "head"):
            self.skip += 1
        elif tag == "img":
            self.out.append(IMG.get(a.get("alt", ""), f"[{a.get('alt', 'img')}]"))
        elif tag == "u":
            self.out.append("**")
        elif tag == "b" and not self.pre:
            self.out.append("**")
        elif tag == "sub":
            self.sub = True
        elif tag == "pre":
            self.pre += 1
            self.out.append("\n\n```\n")
        elif tag in ("h1", "h2", "h3", "h4", "h5"):
            self.out.append("\n\n" + "#" * (int(tag[1]) - 0) + " ")
        elif tag in ("p", "tr", "dl", "ul", "ol", "table"):
            self.out.append("\n\n")
        elif tag == "br":
            self.out.append("\n")
        elif tag in ("li", "dt"):
            self.out.append("\n- ")
        elif tag in ("dd", "td"):
            self.out.append(" ")
        elif tag == "a" and a.get("name"):
            self.out.append(f"\x00ANCHOR:{a['name']}\x00")

    def handle_endtag(self, tag):
        if tag in ("script", "style", "head"):
            self.skip -= 1
        elif tag == "u":
            self.out.append("**")
        elif tag == "b" and not self.pre:
            self.out.append("**")
        elif tag == "sub":
            self.sub = False
        elif tag == "pre":
            self.pre -= 1
            self.out.append("\n```\n\n")
        elif tag in ("h1", "h2", "h3", "h4", "h5", "p"):
            self.out.append("\n\n")

    def handle_data(self, data):
        if self.skip:
            return
        if self.sub:
            data = data.translate(SUBDIGITS)
        if not self.pre:
            data = re.sub(r"\s+", " ", data)
        self.out.append(data)


def tidy(text):
    text = text.replace(" ", " ")
    # transcription typo in the masswerk edition (the printed report has <letter>)
    text = text.replace("<identifier> ::= letter> |", "<identifier> ::= <letter> |")
    text = re.sub(r"\*\*\s*\*\*", "", text)                 # empty bold
    text = re.sub(r"[ \t]+\n", "\n", text)
    text = re.sub(r"\n{3,}", "\n\n", text)
    return text.strip() + "\n"


def main():
    src, out_full, out_noex = sys.argv[1:4]
    raw = open(src, encoding="iso-8859-1").read()
    c = Conv()
    c.feed(raw)
    text = "".join(c.out)
    # cut: from the Summary anchor to the alphabetic index anchor
    start = text.index("\x00ANCHOR:Summary\x00")
    end = text.index("\x00ANCHOR:index\x00")
    body = text[start:end]
    examples_at = body.index("\x00ANCHOR:examples\x00")

    def strip_anchors(t):
        return re.sub(r"\x00ANCHOR:[^\x00]*\x00", "", t)

    full = tidy(strip_anchors(body))

    # no-examples: drop the closing examples section, and each N.N.2. Examples subsection
    noex = strip_anchors(body[:examples_at])
    lines, keep, skipping = noex.split("\n"), [], False
    for ln in lines:
        s = ln.strip()
        if re.match(r"^\*\*\d+\.\d+\.2\.? Examples", s):
            skipping = True
            continue
        if skipping and (re.match(r"^#+ ", s) or re.match(r"^\*\*\d+\.\d+\.\d+\.", s)):
            skipping = False
        if not skipping:
            keep.append(ln)
    noex = tidy("\n".join(keep))

    open(out_full, "w", encoding="utf-8").write(full)
    open(out_noex, "w", encoding="utf-8").write(noex)
    print(f"full: {len(full)} chars, no-examples: {len(noex)} chars")


if __name__ == "__main__":
    main()
