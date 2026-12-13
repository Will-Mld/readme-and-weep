#!/usr/bin/env python3
"""Build the report folder (report/) from the runs.

Usage: python3 scripts/build_report.py [--out report] [--oneshot pilot1] [--agent agent1] [--tarn disguise1]
                                       [--watts 150] [--eur-per-kwh 0.30] [--chf-per-eur 0.926]

Rerun it whenever a run has progressed: everything it writes is regenerated. Hand-written parts live in
report/_src/ and are never overwritten:
  _src/README.md              template of the front page; {{MATRIX}}, {{COST}}, {{TARN_STATUS}} are filled in.
                              For the main report (--out report) the front page is the project's README.md, with
                              its links rebased to report/; for any other --out it is OUT/README.md.
  _src/cells.json             per cell overrides, e.g. {"T1/qwen4": {"verdict": "Super", "best": "F_agent_spec-s03"}}
  _src/reviews/<T>-<col>.md   thorough code review of the cell's best program (pasted into the cell page)
  _src/models/<col>.md        notes on a model (pasted into its model page)
  _src/cost.md                other costs, appended to cost.md
Hand-written pages next to the generated ones (method.md, findings.md, how-to-run.md, code-and-data.md,
run_all.sh) are
not touched either.
"""
import argparse
import csv
import json
import re
import shutil
import statistics
import sys
from collections import Counter, defaultdict
from datetime import datetime
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "scripts"))
import harness as H                                                    # noqa: E402
from hardcode_check import CONTROL, answer_in_source, hardcoded       # noqa: E402
from analyze_code import ACCENT, jensen_calls, strip_strings_comments  # noqa: E402

TASK_SLUG = {"T1": "T1-jensen-sum", "T2": "T2-man-or-boy", "T3": "T3-n-queens", "T4": "T4-own-and-sort"}
TASK_SHORT = {"T1": "T1 Jensen sum", "T2": "T2 Man or boy", "T3": "T3 N-queens", "T4": "T4 own + sort"}

# column id, Ollama model, heading, which runs feed it, notes from `ollama show`
COLUMNS = [
    ("gpt-oss", "gpt-oss:latest", "gpt-oss 20B", ("oneshot", "agent"),
     "gpt-oss:latest = gpt-oss 20B; 20.9B parameters, MXFP4, 13 GB; thinking (default medium)"),
    ("flint", "flint-1.1", "flint-1.1", ("oneshot", "agent"),
     "flint-1.1; 39.8B parameters, Q4_K_M, 24 GB; thinking"),
    ("qwen4", "qwen4:35b-a3b", "qwen4 35B-A3B", ("oneshot", "agent"),
     "qwen4:35b-a3b; mixture of experts (3B active), Q4_K_M, 36 GB (`ollama show`: 56.4B parameters); "
     "thinking (default high)"),
    ("qwen4-tarn", "qwen4:35b-a3b", "qwen4 in Tarn", ("tarn",),
     "the same qwen4 model, but the language is disguised as \"Tarn\" (ALGOL 60 with renamed keywords)"),
]
COND = {  # id: (short, kind, what the model gets)
    "A_notes": ("A", "one answer", "implementation notes only"),
    "B_spec_noex": ("B", "one answer", "Revised Report without its examples + notes"),
    "C_spec_full": ("C", "one answer", "full Revised Report + notes"),
    "D_feedback": ("D", "repair", "as C, plus up to 3 repair rounds that show the compiler/runtime messages"),
    "E_agent_notes": ("E", "tool", "notes + a compile_and_run tool (up to 15 calls)"),
    "F_agent_spec": ("F", "tool", "full Revised Report + notes + the tool"),
    "C_tarn": ("C-Tarn", "one answer", "the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer"),
    "F_tarn": ("F-Tarn", "tool", "the Tarn report + notes + the tool"),
}
COND_ORDER = list(COND)
ABBR = {"translate": "tr", "cc": "cc", "run_error": "rt-err", "run_timeout": "timeout", "wrong_output": "wrong",
        "ok": "ok", "no_code": "none", "forbidden": "forbidden", "ran": "ran", "ran_ok": "ok",
        "ran_wrong": "ran", "ollama_error": "ollama-err", "hardcoded": "fake-ok"}
STAGE_TEXT = {"translate": "rejected by MARST", "cc": "C compile error", "run_error": "runtime error",
              "run_timeout": "time limit", "wrong_output": "wrong output", "ok": "correct",
              "no_code": "no program", "forbidden": "used forbidden `inline`", "ollama_error": "Ollama error",
              "hardcoded": "correct output, but hard-coded", "running": "in progress"}

# MARST message -> plain-English pitfall
MARST_PITFALL = [
    (r"subscripted controlled variable", "a subscripted variable as the `for` loop variable (the Revised Report allows it, MARST does not)"),
    (r"invalid start of program", "the text does not start with `begin` (a `program` header, a title or prose before it)"),
    (r"only one program allowed|semicolon found after program", "text after the final `end` (a second program or a stray `;`)"),
    (r"invalid character", "characters MARST does not accept (e.g. `_` in names, `{ }`)"),
    (r"not declared", "identifiers used without a declaration in scope"),
    (r"declarator .* in invalid position", "declarations after statements (in ALGOL 60 a block's declarations come first)"),
    (r"missing from formal parameter list|not specified|specification part .* incomplete|multiply specified|"
     r"specification part precedes value part|missing semicolon after specification|formal parameter identifier",
     "procedure heading: formal parameters, `value` part and specifications do not agree"),
    (r"multiply declared", "the same name declared twice in one block"),
    (r"number of parameters", "a procedure called with the wrong number of arguments"),
    (r"typeless procedure|as procedure identifier|invalid use of label .* left part",
     "the function result handled wrongly (assignment to the procedure name, or a typeless procedure used as a function)"),
    (r"conflicts with (type|kind)|incompatible|invalid type of assigned|not of (Boolean|arithmetic) type|call by value of",
     "type or kind mismatch between actual and formal parameter, or in an assignment"),
    (r"real constant .* incomplete|subscripted ten", "number syntax (exponent written `e`, or `.5` style constants)"),
    (r"missing|unexpected eof|equal number|invalid use of delimiter|invalid use of period|invalid use of relational|"
     r"invalid use of identifier|invalid use of constant",
     "syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets)"),
]
END_COMMENT = "text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap)"
ACCENT_LABEL = {
    "pascal_var_decl": "Pascal `var` declarations", "pascal_typed_param": "Pascal typed parameters `(x: integer)`",
    "pascal_result_type": "Pascal result type `): integer;`", "pascal_for_to": "Pascal `for … to …` loops",
    "pascal_array_of": "Pascal `array … of`", "pascal_comment": "Pascal comments `{ }` / `(* *)`",
    "end_dot": "Pascal `end.`", "end_keyword": "`end if` / `end for` closers",
    "while_statement": "a `while` statement (ALGOL 60 only has `for … while …`)",
    "repeat_until": "`repeat … until`", "mod_div_operator": "`mod` / `div` operators",
    "type_cast_call": "casts like `real(x)`", "c_return": "`return` (ALGOL 60 assigns to the procedure name)",
    "c_comment": "C comments `//` `/* */`", "c_compound_assign": "C operators `+=` `++`",
    "underscore_ident": "underscores in identifiers", "print_call": "`print`/`writeln` calls",
    "elsif": "`elsif`/`elif`",
}
SPEC_WORDS = {"value", "integer", "real", "Boolean", "boolean", "array", "procedure", "label", "switch", "string"}


# ----------------------------------------------------------------------------- small helpers
def rd(p, limit=None):
    p = Path(p)
    if not p.exists():
        return ""
    with open(p, "rb") as f:
        data = f.read(limit) if limit else f.read()
    return data.decode("utf-8", errors="replace")


def head_tail(p, head=6000, tail=2500):
    """Head and tail of a file that may be huge (some runaway programs wrote 500 MB)."""
    p = Path(p)
    if not p.exists():
        return ""
    size = p.stat().st_size
    if size <= head + tail:
        return rd(p)
    with open(p, "rb") as f:
        a = f.read(head)
        f.seek(size - tail)
        b = f.read()
    return (a.decode("utf-8", "replace") + f"\n[... {size - head - tail:,} bytes cut ...]\n"
            + b.decode("utf-8", "replace"))


def clip(text, max_lines=40, max_chars=3000):
    lines = text.rstrip().splitlines()
    out = "\n".join(lines[:max_lines])[:max_chars]
    if len(lines) > max_lines or len(out) >= max_chars:
        out += f"\n[... {len(lines)} lines in all, cut]"
    return out


def fence(text, lang=""):
    f = "```"
    while f in text:
        f += "`"
    return f"{f}{lang}\n{text.rstrip()}\n{f}\n"


def cellsafe(s):
    return str(s).replace("|", "\\|").replace("\n", " ")


def rel(a, b):
    """Relative link from file a to path b."""
    import os
    return os.path.relpath(b, Path(a).parent).replace("\\", "/")


FRONT = None  # the front page; set in main()


def front(out_dir):
    return FRONT or Path(out_dir) / "README.md"


def rebase_links(md, prefix):
    """Prefix the relative links of a Markdown page that moves out of the folder they are relative to."""
    if prefix in ("", "."):
        return md
    keep = r"(?!https?:|mailto:|#|/)"
    md = re.sub(r"\]\(" + keep + r"([^)\s]+)\)", lambda m: f"]({prefix}/{m.group(1)})", md)
    return re.sub(r'\b(src|href)="' + keep + r'([^"]+)"', lambda m: f'{m.group(1)}="{prefix}/{m.group(2)}"', md)


def write(p, text):
    p = Path(p)
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_text(text, encoding="utf-8")


def fmt_min(s):
    return f"{s / 60:.1f} min" if s is not None else "–"


def stdout_part(run_out):
    return run_out.split("\n--- stderr ---\n")[0]


# ----------------------------------------------------------------------------- program analysis
def procedures(src):
    """Declared procedures: dicts name, type, params, start, body (start, end), spec (True if only a specification)."""
    s = strip_strings_comments(src)
    heads = []
    for m in re.finditer(r"\b(?:(real|integer|Boolean|boolean)\s+)?procedure\s+([A-Za-z]\w*)\s*(?:\(([^)]*)\))?\s*;", s):
        params = [p.strip() for p in (m.group(3) or "").replace(")(", ",").split(",") if p.strip()]
        heads.append({"type": m.group(1), "name": m.group(2), "params": params, "start": m.start(), "hend": m.end()})
    formals = {p for h in heads for p in h["params"]}
    for h in heads:
        h["spec"] = h["name"] in formals and not h["params"]
        h["body"] = None if h["spec"] else body_span(s, h["hend"])
    return s, heads


def body_span(s, pos):
    words = re.compile(r"[A-Za-z][A-Za-z0-9]*")
    i = pos
    while True:                                   # skip value part and specifications
        m = words.search(s, i)
        if not m or s[i:m.start()].strip():
            break
        if m.group(0) in SPEC_WORDS:
            j = s.find(";", m.end())
            if j < 0:
                return (pos, len(s))
            i = j + 1
        else:
            break
    m = words.search(s, i)
    if m and m.group(0) == "begin" and not s[i:m.start()].strip():
        depth = 0
        for t in re.finditer(r"\bbegin\b|\bend\b", s[m.start():]):
            depth += 1 if t.group(0) == "begin" else -1
            if depth == 0:
                return (i, m.start() + t.end())
        return (i, len(s))
    j = s.find(";", i)
    return (i, j if j >= 0 else len(s))


def recursive(s, h):
    if not h["body"]:
        return False
    body = s[h["body"][0]:h["body"][1]]
    return bool(re.search(rf"\b{re.escape(h['name'])}\s*\(", body)) if h["params"] else False


def numbers_check(out, task):
    got, exp = H.numbers_in(stdout_part(out)), task["expected"]
    matched = sum(1 for g, e in zip(got, exp) if H.close(g, e))
    return got, matched, len(got) == len(exp) and matched == len(exp)


def what_it_is(task_id, src):
    """A one-line description of the program's approach."""
    if not src.strip():
        return "no program"
    s, procs = procedures(src)
    decl = [h for h in procs if not h["spec"]]
    lines = src.count("\n") + 1
    bits = [f"{lines} lines, {len(decl)} procedure{'s' * (len(decl) != 1)}"]
    if not CONTROL.search(src):
        return bits[0] + "; no loop, procedure or jump: it can only print fixed numbers"
    if task_id == "T1":
        if jensen_calls(s):
            bits.append("Jensen's device (index and summand passed by name)")
        elif any(h["spec"] for h in procs):
            bits.append("summand passed as a procedure parameter (works, but not Jensen's device)")
        else:
            bits.append("no generic summation by name detected")
        if any(re.search(rf"\b{re.escape(h['name'])}\s*\([^;]*\b{re.escape(h['name'])}\s*\(", s) for h in decl):
            bits.append("the double sum nests the procedure in its own argument")
    elif task_id == "T2":
        knuth = None
        for h in decl:
            if len(h["params"]) >= 6 and h["body"]:
                inner = [g for g in decl if g is not h and h["body"][0] <= g["start"] < h["body"][1] and not g["params"]]
                if inner:
                    knuth = (h, inner[0])
                    break
        if knuth:
            h, b = knuth
            byval = re.search(rf"\bvalue\s+[^;]*\b{re.escape(h['params'][0])}\b", s[h["hend"]:h["body"][0]])
            bits.append(f"Knuth's structure: {h['name']} with a local {b['name']}"
                        + ("" if byval else f", but {h['params'][0]} is not called by value"))
            specs = s[h["hend"]:h["body"][0]]
            if re.search(r"procedure\s+" + re.escape(h["params"][1]) + r"\b", specs):
                bits.append("x1..x5 specified as procedures")
            elif re.search(r"\b(integer|real)\s+[^;]*\b" + re.escape(h["params"][1]) + r"\b", specs):
                bits.append("x1..x5 called by name")
        elif re.search(r"\barray\b", s):
            bits.append("simulates the delayed arguments with arrays (works around call by name)")
        else:
            bits.append("not Knuth's structure")
    elif task_id == "T3":
        rec = [h["name"] for h in decl if recursive(s, h)]
        bits.append(f"recursive {', '.join(rec)}" if rec else "no recursive procedure")
        if re.search(r"\b[Bb]oolean\s+array\b", s):
            bits.append("Boolean arrays")
        if re.search(r"\barray\b[^;]*\[[^\]]*[A-Za-z][^\]]*\]", s):
            bits.append("array bounds computed at run time")
    elif task_id == "T4":
        bits.append("state in an `own` variable" if re.search(r"\bown\b", s) else
                    "no `own` variable (the state lives outside the function, which the task forbids)")
        if "%" in s:
            bits.append("remainder via integer division `%`")
        sorts = [h for h in decl if any(g["spec"] and g["name"] in h["params"] for g in procs)]
        if sorts:
            kind = "recursive sort" if any(recursive(s, h) for h in sorts) else "loop-based sort"
            bits.append(f"{kind}, comparison passed as a procedure parameter")
        else:
            bits.append("no sort with a comparison parameter detected")
    return "; ".join(bits)


def pitfalls(task, src, d, stage, done_reason=None, for_call=False):
    """Main problems of one program, from its compiler/run logs and the code itself."""
    out = []
    tlog = rd(d / "translate.log")
    if stage == "no_code":
        out.append("no program in the reply: " + ("the token budget ran out while the model was still reasoning"
                                                    if done_reason == "length" else "no code block"))
        return out
    if stage == "forbidden":
        out.append("used MARST's `inline` (raw C), which is not allowed")
    errs = [l for l in tlog.splitlines() if ": error:" in l and "detected on the" not in l]
    if stage == "translate" and errs:
        cats = Counter()
        first = {}
        for l in errs:
            msg = l.split("error:", 1)[1].strip()
            for rx, label in MARST_PITFALL:
                if re.search(rx, msg):
                    cats[label] += 1
                    first.setdefault(label, l.strip())
                    break
            else:
                cats[msg] += 1
                first.setdefault(msg, l.strip())
        out.append(f"{len(errs)} MARST error{'s' * (len(errs) != 1)}")
        for label, n in cats.most_common(3):
            out.append(f"{label} (`{first[label][:110]}`)" if label != first[label] else f"`{label[:110]}`")
    if "comment sequence following 'end' contains delimiter" in tlog:
        out.append(END_COMMENT)
    if stage == "cc":
        m = re.search(r"error: (.*)", rd(d / "cc.log"))
        out.append("MARST accepted it but the C compiler failed: " + (m.group(1)[:120] if m else "see cc.log"))
    ro = head_tail(d / "run.out", 4000, 1500)
    if stage == "run_error":
        err = ro.split("--- stderr ---")[-1].strip().splitlines() if "--- stderr ---" in ro else []
        out.append("runtime error: " + (err[0][:140] if err else
                                        "crashed without a message (typically a stack overflow from runaway recursion)"))
    if stage == "run_timeout":
        out.append("did not finish within the time limit (endless loop or runaway recursion)")
    if stage in ("wrong_output", "ran", "ran_wrong") and ro:
        got, matched, _ = numbers_check(ro, task)
        exp = task["expected"]
        bad = next((i for i, (g, e) in enumerate(zip(got, exp)) if not H.close(g, e)), None)
        msg = f"printed {len(got)} numbers, {matched} of {len(exp)} right"
        if bad is not None:
            msg += f"; first wrong: #{bad + 1} is {got[bad]:g}, expected {exp[bad]:g}"
        out.append(msg)
    code = strip_strings_comments(src)
    acc = [ACCENT_LABEL[k] for k, rx in ACCENT.items() if re.search(rx, code, re.M)]
    if acc:
        out.append("borrowed from other languages: " + ", ".join(acc[:4]))
    if stage == "ok" and (not CONTROL.search(src) or answer_in_source(src, task["id"])):
        out.append("HARD-CODED: the expected numbers are written into the program")
    leaks = d / "leaks.json"
    if leaks.exists():
        try:
            lk = json.loads(rd(leaks))
            n = lk.get("count", sum(lk.values()) if isinstance(lk, dict) and all(isinstance(v, int) for v in lk.values()) else 0)
            if n:
                out.append(f"{n} ALGOL word(s) written from memory instead of Tarn ({', '.join(list(lk.get('words', lk))[:5])})")
        except (ValueError, AttributeError, TypeError):
            pass
    if not out and stage in ("ok", "ran_ok"):
        out.append("none found by the automatic checks")
    return out


# ----------------------------------------------------------------------------- loading the runs
class Attempt:
    def __init__(self, run, role, model, cond, task, sample):
        self.run, self.role, self.model, self.cond, self.task, self.sample = run, role, model, cond, task, sample
        self.rounds = {}
        self.dir = ROOT / "runs" / run / H.safe(model) / cond / task / f"s{sample}"
        self.id = f"{cond}-s{sample:02d}"

    @property
    def final(self):
        return next((r for r in self.rounds.values() if r.get("final")), None)

    @property
    def status(self):
        f = self.final
        if not f:
            return "running"
        if f["stage"] == "ok" and hardcoded(self.run, f):
            return "hardcoded"
        return f["stage"]

    def total(self, key):
        """wall_s / output_tokens of the whole attempt (all repair rounds together)."""
        vals = [r.get(key) for r in self.rounds.values() if r.get(key) is not None]
        return sum(vals) if vals else None

    @property
    def tarn(self):
        return self.cond.endswith("_tarn")

    def steps(self):
        """[(label, dir, stage, record or None)] in the order the programs were written."""
        out = []
        f = self.final
        if self.role == "oneshot" or (self.role == "tarn" and self.cond == "C_tarn"):
            for rnd in sorted(self.rounds):
                r = self.rounds[rnd]
                out.append(("Answer" if rnd == 0 else f"Repair round {rnd}", self.dir / f"r{rnd}", r["stage"], r))
        else:
            stages = (f or {}).get("call_stages") or []
            calls = sorted((self.dir / "calls").glob("c[0-9][0-9]")) if (self.dir / "calls").exists() else []
            for i, c in enumerate(calls):
                st = stages[i] if i < len(stages) else "?"
                if st == "ran":
                    _, _, ok = numbers_check(head_tail(c / "run.out"), TASKS[self.task])
                    st = "ran_ok" if ok else "ran_wrong"
                out.append((f"Tool call {i + 1}", c, st, None))
            if f:
                out.append(("Final answer", self.dir / "r0", f["stage"], f))
        return out


def load(runs):
    attempts = {}
    for role, run in runs.items():
        p = ROOT / "runs" / run / "results.jsonl"
        if not run or not p.exists():
            continue
        for line in p.read_text(encoding="utf-8").splitlines():
            r = json.loads(line)
            key = (role, r["model"], r["cond"], r["task"], r["sample"])
            a = attempts.setdefault(key, Attempt(run, role, *key[1:]))
            a.rounds[r.get("round", 0)] = r
        # attempts that have started but have no record yet (the run in progress)
        for d in (ROOT / "runs" / run).glob("*/*/T[0-9]/s*"):
            model_safe, cond, task, s = d.parts[-4:]
            model = next((m for _, m, *_ in COLUMNS if H.safe(m) == model_safe), None)
            if model and (d / "prompt.txt").exists():
                key = (role, model, cond, task, int(s[1:]))
                attempts.setdefault(key, Attempt(run, role, *key[1:]))
    return attempts


TASKS = {p.stem: json.loads(p.read_text()) for p in sorted((ROOT / "tasks").glob("T*.json"))}


def cell_attempts(attempts, col):
    cid, model, _, roles, _ = col
    return [a for a in attempts.values() if a.model == model and a.role in roles]


# ----------------------------------------------------------------------------- verdicts
def tally(atts):
    t = defaultdict(lambda: Counter())
    for a in atts:
        t[a.cond][a.status] += 1
        t[a.cond]["n"] += 1 if a.final else 0
    return t


def verdict(atts, expected=()):
    """(verdict word, detail). expected: the conditions this column runs; one missing here is not started yet."""
    t = tally(atts)
    missing = [c for c in COND_ORDER if c in expected and not t[c]["n"] and not t[c]["running"]]
    g = lambda conds: sum(t[c]["ok"] for c in conds)
    n = lambda conds: sum(t[c]["n"] for c in conds)
    one = [c for c in COND_ORDER if COND[c][1] == "one answer"]
    rep = [c for c in COND_ORDER if COND[c][1] == "repair"]
    tool = [c for c in COND_ORDER if COND[c][1] == "tool"]
    total, fake = g(COND_ORDER), sum(t[c]["hardcoded"] for c in COND_ORDER)
    rate = g(tool) / n(tool) if n(tool) else 0
    if n(COND_ORDER) == 0:
        word = "Not run yet"
    elif total == 0:
        word = "Complete failure" + (" (only fake passes)" if fake else "")
    elif total == 1:
        word = "Lucky once"
    elif rate >= 0.8 and g(one) > 0:
        word = "Super"
    elif rate >= 0.7:
        word = "Good, with a compiler"
    elif rate >= 0.3:
        word = f"With caveat: about 1 in {round(1 / rate)} with a compiler"
    else:
        word = "Rarely"
    parts = []
    for label, conds in (("one answer", one), ("repair", rep), ("compiler tool", tool)):
        if n(conds):
            parts.append(f"{label} {g(conds)}/{n(conds)}")
    if fake:
        parts.append(f"{fake} hard-coded")
    running = sum(t[c]["running"] for c in COND_ORDER)
    if running:
        parts.append(f"{running} running")
    if missing:
        parts.append(", ".join(COND[c][0] for c in missing) + " not started")
    if (running or missing) and n(COND_ORDER):
        word += " so far"
    return word, " · ".join(parts)


def rank(a):
    """Sort key for 'best program' (smaller is better)."""
    order = ["ok", "hardcoded", "wrong_output", "run_timeout", "run_error", "cc", "translate", "forbidden",
             "no_code", "ollama_error", "running"]
    st = a.status
    f = a.final or {}
    src = rd(a.dir / "r0" / "prog.alg") if a.final else ""
    nerr = rd(a.dir / f"r{max(a.rounds) if a.rounds else 0}" / "translate.log").count("error:")
    return (order.index(st) if st in order else 99, -(f.get("matched") or 0), nerr,
            COND_ORDER.index(a.cond), f.get("tool_calls") or 0, src.count("\n"), a.sample)


# ----------------------------------------------------------------------------- pages
def final_dir(a):
    return a.dir / f"r{max(a.rounds)}" if a.rounds else a.dir / "r0"


def program_text(d, tarn):
    if tarn and (d / "prog_tarn.txt").exists():
        return rd(d / "prog_tarn.txt"), "tarn"
    return rd(d / "prog.alg"), "algol"


def steps_compact(a):
    seq = [ABBR.get(st, st) for _, _, st, _ in a.steps()]
    if a.role != "oneshot" and a.final and seq:
        seq = seq[:-1] + ["final " + ABBR.get(a.status, a.status)]
    out, i = [], 0
    while i < len(seq):
        j = i
        while j < len(seq) and seq[j] == seq[i]:
            j += 1
        out.append(seq[i] + (f"×{j - i}" if j - i > 1 else ""))
        i = j
    return " → ".join(out) if out else "–"


def attempt_page(a, path, cell_dir):
    task = TASKS[a.task]
    f = a.final or {}
    prompt_link = rel(path, cell_dir / "prompts" / f"{a.cond}.txt")
    lines = [f"# {TASK_SHORT[a.task]} · {a.model} · {a.cond} · sample {a.sample}", "",
             f"[Back to the cell]({rel(path, cell_dir / 'README.md')}) · [Exact prompt]({prompt_link}) · "
             f"[Model's reasoning]({a.id}.reasoning.md) · [Program files]({a.id}/)", "",
             f"**Result:** {STAGE_TEXT.get(a.status, a.status)}"]
    facts = []
    if a.total("wall_s") is not None:
        facts.append(f"time {fmt_min(a.total('wall_s'))}")
    if a.total("output_tokens"):
        facts.append(f"{a.total('output_tokens'):,} output tokens")
    if len(a.rounds) > 1:
        facts.append(f"{len(a.rounds)} rounds")
    if f.get("tool_calls") is not None:
        facts.append(f"{f['tool_calls']} tool calls")
    if f.get("last_call_ok") is not None:
        facts.append("last test run was " + ("correct" if f["last_call_ok"] else "not correct"))
    if f.get("done_reason"):
        facts.append(f"done_reason {f['done_reason']}")
    if facts:
        lines[-1] += " · " + " · ".join(facts)
    lines += ["", f"Condition {COND[a.cond][0]}: {COND[a.cond][2]}. Run `{a.run}`, seed {1000 * a.sample + 17}.", ""]

    step_files = {}
    for label, d, st, rec in a.steps():
        code, lang = program_text(d, a.tarn)
        if code:
            num = re.search(r"\d+$", label)
            name = ("final" if label == "Final answer" else "answer" if label == "Answer" else
                    ("call" if label.startswith("Tool") else "repair") + f"{int(num.group(0)):02d}")
            fn = f"{name}.{'tarn' if lang == 'tarn' else 'alg'}"
            write(path.parent / a.id / fn, code)
            if lang == "tarn":
                write(path.parent / a.id / f"{name}.alg", rd(d / "prog.alg"))
            step_files[label] = fn
    if not step_files:  # no step has a program (every reply ran out of tokens, or still running): no folder
        lines[2] = lines[2].replace(f" · [Program files]({a.id}/)", "")

    if a.role == "oneshot" or a.cond == "C_tarn":
        for label, d, st, rec in a.steps():
            rnd = int(d.name[1:])
            if rnd > 0:
                prev = a.dir / f"r{rnd - 1}"
                ev = {"stage": a.rounds[rnd - 1]["stage"],
                      "log": rd(prev / "translate.log") + rd(prev / "cc.log")
                      if a.rounds[rnd - 1]["stage"] in ("translate", "cc") else head_tail(prev / "run.out", 2000, 2000),
                      "stdout": stdout_part(head_tail(prev / "run.out", 3000, 2000))}
                lines += [f"### Repair message sent to the model before round {rnd}", "",
                          "(Rebuilt with the harness's own `feedback_message` from the stored logs.)", "",
                          fence(clip(H.feedback_message(ev), 60, 4000)), ""]
            lines += step_section(a, label, d, st, rec, step_files, task)
            reply = rd(d / "reply.md")
            if reply.strip():
                lines += ["<details><summary>The model's whole reply (text around the code)</summary>", "",
                          fence(clip(reply, 200, 12000), "markdown"), "</details>", ""]
    else:
        lines += agent_conversation(a, step_files, task)
    write(path, "\n".join(lines))
    reasoning_page(a, path.parent / f"{a.id}.reasoning.md")


def step_section(a, label, d, st, rec, step_files, task):
    code, lang = program_text(d, a.tarn)
    out = [f"## {label}: {STAGE_TEXT.get(st, {'ran_ok': 'ran, output correct', 'ran_wrong': 'ran, output not correct'}.get(st, st))}", ""]
    if not code.strip():
        out += ["No program.", ""]
        pits = pitfalls(task, "", d, "no_code", (rec or {}).get("done_reason"))
        out += [f"**Quick review.** {'; '.join(pits)}", ""]
        return out
    alg = rd(d / "prog.alg") or code
    pits = pitfalls(task, alg, d, st, (rec or {}).get("done_reason"))
    out += [f"**Quick review.** *What it is:* {what_it_is(a.task, alg)}. *Main pitfalls:* {'; '.join(pits)}.", ""]
    if label in step_files:
        out += [f"File: [{step_files[label]}]({a.id}/{step_files[label]})", ""]
    out += [fence(code, lang)]
    if lang == "tarn":
        out += ["<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>", "",
                fence(alg, "algol"), "</details>", ""]
    tlog = rd(d / "translate.log").strip()
    if tlog:
        out += ["MARST messages:", "", fence(clip(tlog, 25, 2500)), ""]
    cc = rd(d / "cc.log").strip()
    if cc:
        out += ["C compiler messages:", "", fence(clip(cc, 15, 1500)), ""]
    ro = head_tail(d / "run.out", 3000, 1500).strip()
    if ro:
        out += ["Program output:", "", fence(clip(ro, 30, 2500)), ""]
    return out


def agent_conversation(a, step_files, task):
    tr_path = a.dir / "transcript.json"
    steps = {label: (d, st) for label, d, st, _ in a.steps()}
    out = ["## The conversation", "",
           "The first message is the prompt (linked above). Every program the model sent to the tool is shown "
           "with a quick review, followed by what the tool answered (exactly what the model saw).", ""]
    if not tr_path.exists():
        out += ["(No transcript yet: the attempt is still running.)", ""]
        for label, (d, st) in steps.items():
            out += step_section(a, label, d, st, None, step_files, task)
        return out
    msgs = json.loads(rd(tr_path))
    call = 0
    for m in msgs[1:]:
        role = m.get("role")
        if role == "assistant":
            text = (m.get("content") or "").strip()
            if text and not m.get("tool_calls"):
                continue                                   # the final answer: shown below with its review
            if text:
                out += ["**Model:**", "", "> " + clip(text, 25, 2500).replace("\n", "\n> "), ""]
        elif role == "tool":
            content = m.get("content") or ""
            if not (content.startswith("error: call compile_and_run") or content.startswith("Tool call limit")):
                call += 1
                label = f"Tool call {call}"
                if label in steps:
                    d, st = steps[label]
                    out += step_section(a, label, d, st, None, step_files, task)
            out += ["**Tool answered:**", "", fence(clip(content, 40, 3000)), ""]
        elif role == "user":
            out += [f"**Harness:** {clip(m.get('content') or '', 5, 600)}", ""]
    if "Final answer" in steps:
        d, st = steps["Final answer"]
        out += step_section(a, "Final answer", d, st, a.final, step_files, task)
        final_msg = next((m for m in reversed(msgs) if m.get("role") == "assistant" and not m.get("tool_calls")), None)
        if final_msg and (final_msg.get("content") or "").strip():
            out += ["<details><summary>The model's whole final reply</summary>", "",
                    fence(clip(final_msg["content"], 200, 12000), "markdown"), "</details>", ""]
    return out


def reasoning_page(a, path):
    parts = [f"# Reasoning of {a.model} · {a.cond} · {a.task} · sample {a.sample}", "",
             "The model's thinking, as returned by Ollama, unedited.", ""]
    if (a.dir / "turns").exists():
        for t in sorted((a.dir / "turns").glob("t*.json")):
            try:
                msg = json.loads(rd(t)).get("message", {})
            except ValueError:
                continue
            parts += [f"## Turn {int(t.stem[1:])}", "", msg.get("thinking") or "(no reasoning)", ""]
    else:
        for rnd in sorted(a.rounds) or [0]:
            th = rd(a.dir / f"r{rnd}" / "thinking.md")
            parts += [f"## Round {rnd}", "", th or "(no reasoning)", ""]
    write(path, "\n".join(parts))


def best_attempt(atts, override):
    done = [a for a in atts if a.final]
    if override:
        for a in done:
            if a.id == override:
                return a
    return min(done, key=rank) if done else None


def cell_page(col, task_id, atts, out_dir, overrides, src_dir, expected=()):
    cid, model, title, roles, _ = col
    cdir = out_dir / TASK_SLUG[task_id] / cid
    if cdir.exists():
        shutil.rmtree(cdir)
    key = f"{task_id}/{cid}"
    ov = overrides.get(key, {})
    word, detail = verdict(atts, expected)
    word = ov.get("verdict", word)
    path = cdir / "README.md"
    L = [f"# {TASK_SHORT[task_id]} × {title}", "",
         f"[Report]({rel(path, front(out_dir))}) · [Task]({rel(path, out_dir / TASK_SLUG[task_id] / 'README.md')})"
         f" · [Model]({rel(path, out_dir / 'models' / (cid + '.md'))}) · [Log](log.txt) · [Prompts](prompts/)", "",
         f"**Verdict: {word}** ({detail})", ""]
    if ov.get("note"):
        L += [ov["note"], ""]

    # results per condition
    L += ["## Results per condition", "",
          "| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |",
          "|---|---|---|---|---|---|---|"]
    by_cond = defaultdict(list)
    for a in atts:
        by_cond[a.cond].append(a)
    for c in [c for c in COND_ORDER if c in by_cond]:
        aa = sorted(by_cond[c], key=lambda a: a.sample)
        done = [a for a in aa if a.final]
        st = Counter(a.status for a in done)
        other = ", ".join(f"{STAGE_TEXT.get(k, k)} {v}" for k, v in st.most_common() if k not in ("ok", "hardcoded"))
        if len(done) < len(aa):
            other += (", " if other else "") + f"in progress {len(aa) - len(done)}"
        times = [a.total("wall_s") for a in done if a.total("wall_s")]
        L.append(f"| {COND[c][0]} `{c}` | {COND[c][2]} | {st['ok']}/{len(done)} | {st['hardcoded'] or ''} | "
                 f"{other or '–'} | {fmt_min(statistics.median(times)) if times else '–'} | "
                 f"[{c}.txt](prompts/{c}.txt) |")
    L.append("")

    # prompts
    pdir = cdir / "prompts"
    for c, aa in by_cond.items():
        prompts = {a.sample: rd(a.dir / "prompt.txt") for a in aa if (a.dir / "prompt.txt").exists()}
        if prompts:
            uniq = set(prompts.values())
            write(pdir / f"{c}.txt", next(iter(uniq)) if len(uniq) == 1 else
                  "\n\n".join(f"===== sample {s} =====\n{p}" for s, p in sorted(prompts.items())))
    write(pdir / "README.md", PROMPTS_README)

    # best program
    best = best_attempt(atts, ov.get("best"))
    L += ["## Best program", ""]
    if best:
        d = final_dir(best)
        code, lang = program_text(d, best.tarn)
        why = ("the first correct, not hard-coded program by the ranking: least help (condition order A…F), "
               "fewest tool calls, shortest" if best.status == "ok" else
               "no correct program; this is the closest miss (ranked by how far it got: wrong output, then "
               "runtime error, then compile errors, fewest errors first)")
        auto = best_attempt(atts, None)
        if ov.get("best") and auto is not best:
            why = "picked by hand for the review"
        fn = "best." + ("tarn" if lang == "tarn" else "alg")
        if code:
            write(cdir / fn, code)
            if lang == "tarn":
                write(cdir / "best.alg", rd(d / "prog.alg"))
        L += [f"From [{best.id}](attempts/{best.id}.md): {STAGE_TEXT.get(best.status, best.status)} ({why}). "
              f"File: [{fn}]({fn})", ""]
        alg = rd(d / "prog.alg") or code
        if code:
            L += [f"*What it is:* {what_it_is(task_id, alg)}.", "",
                  f"*Automatic checks:* {'; '.join(pitfalls(TASKS[task_id], alg, d, best.final['stage'], best.final.get('done_reason')))}.", "",
                  fence(code, lang)]
            ro = stdout_part(head_tail(d / "run.out", 2000, 500)).strip()
            if ro:
                L += ["Output:", "", fence(clip(ro, 25, 1500)), ""]
    else:
        L += ["No finished attempt yet.", ""]

    review = src_dir / "reviews" / f"{task_id}-{cid}.md"
    L += ["## Code review", ""]
    if review.exists():
        L += [rd(review).strip(), ""]
    elif best and best.status != "ok":
        L += ["No correct program, so there is no full review. The automatic checks above say what went wrong "
              "with the closest miss, and every attempt below has a quick review.", ""]
    else:
        L += ["*Not written yet.*", ""]

    # history
    L += ["## History: every attempt", "",
          "Steps: `tr` = rejected by MARST, `cc` = C compile error, `rt-err` = runtime error, `wrong` = wrong output, "
          "`ok` = correct, `none` = no program, `fake-ok` = right numbers but hard-coded; for tool calls `ran` = "
          "compiled and ran, output not (yet) correct. The quick review is about the final program.", "",
          "| Attempt | Result | Steps | What the final program is | Main pitfalls |", "|---|---|---|---|---|"]
    rows = []
    for a in sorted(atts, key=lambda a: (COND_ORDER.index(a.cond), a.sample)):
        page = cdir / "attempts" / f"{a.id}.md"
        attempt_page(a, page, cdir)
        if a.final:
            d = final_dir(a)
            alg = rd(d / "prog.alg")
            wi = what_it_is(task_id, alg) if alg else "no program"
            pits = pitfalls(TASKS[task_id], alg, d, a.final["stage"], a.final.get("done_reason")) if alg else \
                pitfalls(TASKS[task_id], "", d, "no_code", a.final.get("done_reason"))
        else:
            wi, pits = "in progress", []
        rows.append(f"| [{a.id}](attempts/{a.id}.md) | {STAGE_TEXT.get(a.status, a.status)} | {cellsafe(steps_compact(a))} | "
                    f"{cellsafe(wi)} | {cellsafe('; '.join(pits[:3]))} |")
    L += rows + [""]

    # log
    write(cdir / "log.txt", cell_log(model, task_id, set(by_cond)))
    write(path, "\n".join(L))
    return word, detail, best


PROMPTS_README = """# Prompts

Each `<condition>.txt` is the exact first message the model received (the same for every sample of that
condition; if samples had differed, the file would list each one).

What else the model saw:
- **D (repair rounds):** after a failed answer, a message with the compiler/runtime messages, shown in each
  attempt page.
- **E/F and F-Tarn (tool):** the tool definition below, the tool's answers (in the attempt pages), and these
  harness messages when they applied: a reminder to test before answering, "Tool call limit reached",
  "Time is up" / "The conversation is getting too long", "You ran out of output space".
- No system prompt was used. Settings: `think: true`, seed per sample, `num_ctx` and `num_predict` as in
  [method](../../../method.md).

Tool definition (ALGOL names; in Tarn "ALGOL 60" reads "Tarn" and "GNU MARST" reads "the translator"):

```json
{"type": "function", "function": {"name": "compile_and_run",
  "description": "Translate a complete ALGOL 60 program with GNU MARST, compile it and run it. Returns the translator or compiler messages if it does not compile; otherwise what the program wrote to standard output and standard error.",
  "parameters": {"type": "object", "properties": {"program": {"type": "string", "description": "The complete ALGOL 60 program text."}}, "required": ["program"]}}}
```
"""


FALLBACK_README = """# ALGOL 60 from the spec: results

Built {{BUILT}}. Tarn control: {{TARN_STATUS}}.

{{MATRIX}}

Cost: {{COST}}.

Per model: [gpt-oss](models/gpt-oss.md) · [flint](models/flint.md) · [qwen4](models/qwen4.md) ·
[qwen4 in Tarn](models/qwen4-tarn.md) · [all attempts as CSV](data/attempts.csv)

(Write report/_src/README.md to replace this page; see scripts/build_report.py.)
"""

LOG_FILES = []


def cell_log(model, task_id, conds):
    rx = re.compile(rf"\[{re.escape(model)} (\S+) {task_id} s\d+")
    out = []
    for lf in LOG_FILES:
        keep = [l for l in rd(lf).splitlines() if (m := rx.search(l)) and m.group(1) in conds]
        if keep:
            out += [f"===== {lf.name}", *keep, ""]
    return "\n".join(out) + "\n"


def task_page(task_id, out_dir, cells):
    t = TASKS[task_id]
    path = out_dir / TASK_SLUG[task_id] / "README.md"
    ref = rd(ROOT / "tasks" / "reference" / f"{task_id}.alg")
    write(path.parent / "reference.alg", ref)
    L = [f"# {TASK_SHORT[task_id]}: {t['title']}", "", f"[Report]({rel(path, front(out_dir))})", "",
         f"**What it tests:** {t['feature']}.", "", "## Results", "",
         "| Model | Verdict | Details |", "|---|---|---|"]
    for col in COLUMNS:
        word, detail, _ = cells[(task_id, col[0])]
        L.append(f"| [{col[2]}]({col[0]}/README.md) | **{word}** | {detail} |")
    L += ["", "## The task, exactly as the models got it", "", fence(t["prompt"].strip(), "text"),
          "## Expected output", "", fence(" ".join(f"{v:g}" if isinstance(v, float) else str(v) for v in t["expected"])),
          "Numbers are compared in order, real numbers to a relative 1e-6; text between them is ignored.", "",
          "## Reference solution", "",
          "Written with full knowledge of ALGOL 60 and checked on MARST ([reference.alg](reference.alg)). "
          "The models never saw it.", "", fence(ref, "algol")]
    write(path, "\n".join(L))


def model_page(col, attempts, out_dir, cells, src_dir):
    cid, model, title, roles, info = col
    path = out_dir / "models" / f"{cid}.md"
    atts = cell_attempts(attempts, col)
    L = [f"# {title}", "", f"[Report]({rel(path, front(out_dir))})", "", f"**Model:** {info}.", ""]
    notes = src_dir / "models" / f"{cid}.md"
    if notes.exists():
        L += [rd(notes).strip(), ""]
    conds = [c for c in COND_ORDER if any(a.cond == c for a in atts)]
    L += ["## Correct programs per task and condition", "",
          "| Task | Verdict | " + " | ".join(COND[c][0] for c in conds) + " |",
          "|---|---|" + "---|" * len(conds)]
    for task_id in TASKS:
        word, _, _ = cells[(task_id, cid)]
        row = []
        for c in conds:
            aa = [a for a in atts if a.task == task_id and a.cond == c and a.final]
            ok = sum(a.status == "ok" for a in aa)
            fake = sum(a.status == "hardcoded" for a in aa)
            row.append(f"{ok}/{len(aa)}" + (f" (+{fake} fake)" if fake else "") if aa else "–")
        L.append(f"| [{TASK_SHORT[task_id]}](../{TASK_SLUG[task_id]}/{cid}/README.md) | {word} | " + " | ".join(row) + " |")
    L += ["", "Conditions: " + "; ".join(f"**{COND[c][0]}** {COND[c][2]}" for c in conds) + ".", ""]

    # what goes wrong: over every program the model wrote
    cats, acc, nprog = Counter(), Counter(), 0
    for a in atts:
        for _, d, st, _ in a.steps():
            src = rd(d / "prog.alg")
            if not src:
                continue
            nprog += 1
            code = strip_strings_comments(src)
            for k, rx in ACCENT.items():
                if re.search(rx, code, re.M):
                    acc[ACCENT_LABEL[k]] += 1
            for l in rd(d / "translate.log").splitlines():
                if ": error:" in l and "detected on the" not in l:
                    msg = l.split("error:", 1)[1]
                    cats[next((lab for rx, lab in MARST_PITFALL if re.search(rx, msg)), "other")] += 1
    L += [f"## What goes wrong (all {nprog} programs it wrote, including tool-call tests and repairs)", "",
          "| MARST error kind | Errors |", "|---|---|"]
    L += [f"| {cellsafe(k)} | {v} |" for k, v in cats.most_common(10)] or ["| none | |"]
    L += ["", "| Borrowed from other languages | Programs |", "|---|---|"]
    L += [f"| {cellsafe(k)} | {v} |" for k, v in acc.most_common(10)] or ["| none | |"]
    write(path, "\n".join(L) + "\n")


def matrix(cells, out_dir):
    L = ["| Task | " + " | ".join(c[2] for c in COLUMNS) + " |", "|---|" + "---|" * len(COLUMNS)]
    for task_id in TASKS:
        row = []
        for col in COLUMNS:
            word, detail, _ = cells[(task_id, col[0])]
            row.append(f"[**{word}**]({TASK_SLUG[task_id]}/{col[0]}/README.md)<br><sub>{detail}</sub>")
        L.append(f"| [{TASK_SHORT[task_id]}]({TASK_SLUG[task_id]}/README.md) | " + " | ".join(row) + " |")
    return "\n".join(L)


def cost(out_dir, watts, eur, chf_per_eur, extra=""):
    """Model time from every results.jsonl under runs/ (including superseded and test runs)."""
    money = lambda kwh: f"EUR {kwh * eur:.2f} / Fr. {kwh * eur * chf_per_eur:.2f}"
    rows, total = [], 0.0
    for p in sorted((ROOT / "runs").rglob("results.jsonl")):
        recs = [json.loads(l) for l in p.read_text().splitlines() if l.strip()]
        s = sum(r.get("wall_s") or 0 for r in recs)
        total += s
        rows.append((str(p.parent.relative_to(ROOT / "runs")), len(recs), s))
    starts = []
    for p in (ROOT / "runs").rglob("config.json*"):
        for l in p.read_text().splitlines():
            try:
                starts.append(datetime.strptime(json.loads(l)["started"], "%Y-%m-%d %H:%M:%S"))
            except (ValueError, KeyError, TypeError):
                pass
    last = max(p.stat().st_mtime for p in (ROOT / "runs").rglob("results.jsonl"))
    span_h = (datetime.fromtimestamp(last) - min(starts)).total_seconds() / 3600 if starts else 0
    h = total / 3600
    kwh = h * watts / 1000
    L = ["# Cost", "", f"[Report]({rel(out_dir / 'cost.md', front(out_dir))})", "",
         f"Assumption: the laptop draws **{watts} W** in all while it works (the GPU alone about 40–50 W), "
         f"and electricity costs **EUR {eur:.2f}/kWh**; francs at 1 EUR = {chf_per_eur} CHF "
         f"(change with `--watts` / `--eur-per-kwh` / `--chf-per-eur`).", "",
         "| Run | Records | Model time |", "|---|---|---|"]
    L += [f"| `{r}` | {n} | {s / 3600:.1f} h |" for r, n, s in rows]
    L += [f"| **all** | | **{h:.1f} h** |", "",
          f"- Model time (sum of the time every attempt took, including test runs and attempts that were "
          f"later redone): **{h:.1f} h** → **{kwh:.1f} kWh** → **{money(kwh)}**.",
          f"- Calendar time from the first run to the latest result: {span_h:.0f} h "
          f"({span_h * watts / 1000:.1f} kWh, {money(span_h * watts / 1000)} if the laptop is counted the whole time).",
          "- Not included: the electricity for building the setup.", ""]
    if extra.strip():  # report/_src/cost.md: hand-written costs, e.g. the assistant that ran the experiment
        L += [extra.strip(), ""]
    write(out_dir / "cost.md", "\n".join(L))
    return (f"**{h:.0f} hours** of laptop time ≈ **{kwh:.0f} kWh** at {watts:.0f}W approx. "
            f"**Fr. {kwh * eur * chf_per_eur:.2f}**/**EUR {kwh * eur:.2f}** at EUR {eur:.2f}/kWh ([details](cost.md))")


def attempts_csv(attempts, out_dir):
    with open(out_dir / "data" / "attempts.csv", "w", newline="", encoding="utf-8") as fh:
        w = csv.writer(fh)
        w.writerow(["run", "model", "condition", "task", "sample", "status", "steps", "wall_s", "output_tokens",
                    "tool_calls", "what_it_is"])
        for a in sorted(attempts.values(), key=lambda a: (a.model, COND_ORDER.index(a.cond), a.task, a.sample)):
            f = a.final or {}
            alg = rd(final_dir(a) / "prog.alg") if a.final else ""
            w.writerow([a.run, a.model, a.cond, a.task, a.sample, a.status, steps_compact(a), a.total("wall_s"),
                        a.total("output_tokens"), f.get("tool_calls"), what_it_is(a.task, alg) if alg else ""])


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", default=str(ROOT / "report"))
    ap.add_argument("--oneshot", default="pilot1")
    ap.add_argument("--agent", default="agent1")
    ap.add_argument("--tarn", default="disguise1")
    ap.add_argument("--watts", type=float, default=150)
    ap.add_argument("--eur-per-kwh", type=float, default=0.30)
    ap.add_argument("--chf-per-eur", type=float, default=0.926)  # the rate in the owner's own README edit
    ap.add_argument("--front", default=None,
                    help="front page path; default: the project README.md for --out report, else OUT/README.md")
    a = ap.parse_args()
    global FRONT
    main_report = Path(a.out).resolve() == (ROOT / "report").resolve()
    FRONT = Path(a.front) if a.front else (ROOT / "README.md" if main_report else Path(a.out) / "README.md")
    out_dir, src_dir = Path(a.out), Path(a.out) / "_src"
    (out_dir / "data").mkdir(parents=True, exist_ok=True)
    overrides = json.loads(rd(src_dir / "cells.json") or "{}")
    LOG_FILES.extend(sorted((ROOT / "logs").glob("*.log"), key=lambda p: p.stat().st_mtime))

    attempts = load({"oneshot": a.oneshot, "agent": a.agent, "tarn": a.tarn})
    cells = {}
    for col in COLUMNS:
        atts = cell_attempts(attempts, col)
        expected = {x.cond for x in atts}
        for task_id in TASKS:
            ta = [x for x in atts if x.task == task_id]
            cells[(task_id, col[0])] = cell_page(col, task_id, ta, out_dir, overrides, src_dir, expected)
            print(f"{task_id} {col[0]:11} {cells[(task_id, col[0])][0]}: {cells[(task_id, col[0])][1]}", flush=True)
    for task_id in TASKS:
        task_page(task_id, out_dir, cells)
    for col in COLUMNS:
        model_page(col, attempts, out_dir, cells, src_dir)
    cost_line = cost(out_dir, a.watts, a.eur_per_kwh, a.chf_per_eur, rd(src_dir / "cost.md"))
    attempts_csv(attempts, out_dir)

    tarn = [x for x in attempts.values() if x.role == "tarn"]
    tarn_done = sum(1 for x in tarn if x.final)
    tarn_status = (f"still in progress ({tarn_done} attempts finished so far)" if any(not x.final for x in tarn)
                   else "complete")
    template = rd(src_dir / "README.md") or FALLBACK_README
    readme = (template.replace("{{MATRIX}}", matrix(cells, out_dir)).replace("{{COST}}", cost_line)
              .replace("{{TARN_STATUS}}", tarn_status)
              .replace("{{BUILT}}", datetime.now().strftime("%Y-%m-%d %H:%M")))
    write(FRONT, rebase_links(readme, rel(FRONT, out_dir)))  # rel(FRONT, out_dir): "report", or "." if inside
    if FRONT.resolve() != (out_dir / "README.md").resolve():
        (out_dir / "README.md").unlink(missing_ok=True)  # a front page from before it moved
    print("report written to", out_dir, "- front page:", FRONT)


if __name__ == "__main__":
    main()
