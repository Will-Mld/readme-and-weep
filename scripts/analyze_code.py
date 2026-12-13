#!/usr/bin/env python3
"""What does the code look like? Static analysis of every program in a run.

For each program (runs/<run-id>/<model>/<cond>/<task>/s<k>/r<n>/prog.alg) it counts
  * "accent" markers: constructs borrowed from other languages (Pascal, C, Modula/Ada, ...),
  * ALGOL 60 features the program uses,
and, where the translate log is missing (older runs), re-runs MARST to get its messages.

Usage: analyze_code.py <run-id> [--final-only] [--csv out.csv]
"""
import argparse
import collections
import csv
import json
import re
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
MARST = ROOT / "tools" / "marst" / "bin" / "marst"

# constructs that are not ALGOL 60 (or not in MARST's representation) and betray another language
ACCENT = {
    "pascal_var_decl":    r"(^|;|\bbegin)\s*var\b",
    "pascal_typed_param": r"\(\s*\w+(\s*,\s*\w+)*\s*:\s*(integer|real|boolean|Boolean)\b",
    "pascal_result_type": r"\)\s*:\s*(integer|real|boolean|Boolean)\s*;",
    "pascal_for_to":      r"\bfor\b[^;]*?:=[^;]*?\b(to|downto)\b",
    "pascal_array_of":    r"\barray\b[^;]*\bof\b",
    "pascal_comment":     r"\(\*|\{",
    "end_dot":            r"\bend\s*\.\s*$",
    "end_keyword":        r"\bend\s+(for|if|while|procedure|loop)\b",
    "while_statement":    r"(^|;|\bbegin|\bdo|\bthen|\belse)\s*while\b",
    "repeat_until":       r"\brepeat\b",
    "mod_div_operator":   r"\w\s+(mod|div)\s+\w",
    "type_cast_call":     r"\b(real|integer|float|int)\s*\(",
    "c_return":           r"\breturn\b",
    "c_comment":          r"//|/\*",
    "c_compound_assign":  r"\+=|-=|\*=|\+\+|--\s*;",
    "underscore_ident":   r"[A-Za-z0-9]_[A-Za-z0-9]",
    "print_call":         r"\b(writeln|write|printf|print|println)\s*\(",
    "elsif":              r"\belsif\b|\belif\b|\belseif\b",
}
# ALGOL 60 features
FEATURES = {
    "own":           r"\bown\b",
    "value_part":    r"\bvalue\b",
    "step_until":    r"\bstep\b[^;]*?\buntil\b",
    "for_while":     r"\bfor\b[^;]*?\bwhile\b",
    "go_to":         r"\bgo\s*to\b",
    "switch":        r"\bswitch\b",
    "comment":       r"\bcomment\b",
    "int_division":  r"%",
    "entier":        r"\bentier\b",
    "boolean_array": r"\b[Bb]oolean\s+array\b",
    "proc_spec":     r"\b(real|integer|[Bb]oolean)?\s*procedure\s+\w+(\s*,\s*\w+)*\s*;",  # procedure in a specification part
}


def strip_strings_comments(code):
    code = re.sub(r'"(\\.|[^"\\])*"', '""', code)
    return re.sub(r"\bcomment\b[^;]*;", "comment;", code)


def split_args(s):
    args, depth, cur = [], 0, ""
    for ch in s:
        if ch in "([":
            depth += 1
        elif ch in ")]":
            depth -= 1
        if ch == "," and depth == 0:
            args.append(cur.strip()); cur = ""
        else:
            cur += ch
    if cur.strip():
        args.append(cur.strip())
    return args


def jensen_calls(code):
    """Calls where one actual parameter is a bare variable X and another is an expression containing X:
    the signature of Jensen's device (call by name), e.g. sum(i, 1, 10, i*i)."""
    hits = 0
    for m in re.finditer(r"\b([A-Za-z]\w*)\s*\(", code):
        start, depth, i = m.end(), 1, m.end()
        while i < len(code) and depth:
            depth += {"(": 1, ")": -1}.get(code[i], 0)
            i += 1
        args = split_args(code[start:i - 1])
        bare = {a for a in args if re.fullmatch(r"[A-Za-z]\w*", a)}
        for x in bare:
            if any(a != x and re.search(rf"\b{x}\b", a) and re.search(r"[-+*/^%]", a) for a in args):
                hits += 1
                break
    return hits


def marst_log(d):
    log = d / "translate.log"
    if log.exists():
        return log.read_text(encoding="utf-8", errors="replace")
    if not (d / "prog.alg").exists():
        return ""
    r = subprocess.run([str(MARST), "prog.alg", "-o", "/dev/null"], cwd=d, capture_output=True, text=True)
    text = r.stdout + r.stderr
    log.write_text(text, encoding="utf-8")
    return text


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("run_id")
    ap.add_argument("--final-only", action="store_true", help="only the last round of each sample")
    ap.add_argument("--csv")
    args = ap.parse_args()
    rundir = ROOT / "runs" / args.run_id

    results = {}
    for line in (rundir / "results.jsonl").read_text().splitlines():
        r = json.loads(line)
        results[(r["model"], r["cond"], r["task"], r["sample"], r["round"])] = r

    rows = []
    for (model, cond, task, s, rnd), r in sorted(results.items()):
        if args.final_only and not r.get("final"):
            continue
        d = rundir / re.sub(r"[^A-Za-z0-9._-]", "_", model) / cond / task / f"s{s}" / f"r{rnd}"
        if not (d / "prog.alg").exists():
            continue
        code = strip_strings_comments((d / "prog.alg").read_text(encoding="utf-8", errors="replace"))
        flags = lambda table: {k: bool(re.search(p, code, re.M)) for k, p in table.items()}
        acc, feat = flags(ACCENT), flags(FEATURES)
        log = marst_log(d)
        rows.append({"model": model, "cond": cond, "task": task, "sample": s, "round": rnd,
                     "stage": r["stage"], "ok": r["ok"], "lines": code.count("\n") + 1,
                     "marst_errors": log.count("error:"),
                     "first_error": next((l for l in log.splitlines() if "error:" in l), ""),
                     "accent_count": sum(acc.values()), "jensen": jensen_calls(code) > 0,
                     **{f"acc_{k}": v for k, v in acc.items()}, **{f"alg_{k}": v for k, v in feat.items()}})

    if args.csv:
        with open(args.csv, "w", newline="", encoding="utf-8") as f:
            w = csv.DictWriter(f, fieldnames=list(rows[0]))
            w.writeheader(); w.writerows(rows)

    groups = collections.defaultdict(list)
    for r in rows:
        groups[(r["model"], r["cond"])].append(r)
    for (model, cond), g in sorted(groups.items()):
        n = len(g)
        print(f"\n== {model} / {cond}: {n} programs, pass {sum(r['ok'] for r in g)}, "
              f"mean accent markers {sum(r['accent_count'] for r in g) / n:.1f}, "
              f"mean MARST errors {sum(r['marst_errors'] for r in g) / n:.1f}")
        acc = collections.Counter(k[4:] for r in g for k, v in r.items() if k.startswith("acc_") and v)
        alg = collections.Counter(k[4:] for r in g for k, v in r.items() if k.startswith("alg_") and v)
        print("   accent:  " + (", ".join(f"{k} {v}/{n}" for k, v in acc.most_common()) or "none"))
        print("   algol:   " + (", ".join(f"{k} {v}/{n}" for k, v in alg.most_common()) or "none"))
        t1 = [r for r in g if r["task"] == "T1"]
        if t1:
            print(f"   T1 Jensen's device: {sum(r['jensen'] for r in t1)}/{len(t1)}")


if __name__ == "__main__":
    main()
