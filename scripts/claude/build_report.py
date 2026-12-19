#!/usr/bin/env python3
"""Build claude-report/ (the follow-up with Claude models) in the same format as report/.

Usage: python3 scripts/claude/build_report.py        (needs runs/claude1, see import_runs.py)
Reuses the program analysis of scripts/build_report.py unchanged. The front page comes from
claude-report/_src/README.md. Hand-written pages (method.md, findings.md, review.md, how-to-run.md) are not touched.
"""
import csv
import json
import shutil
import statistics
import sys
from collections import Counter, defaultdict
from math import sqrt
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "scripts"))
import build_report as B                                              # noqa: E402
import hardcode_check as HC                                           # noqa: E402

RUN, OUT = ROOT / "runs" / "claude1", ROOT / "claude-report"
TASKS = {p.stem: json.loads(p.read_text()) for k in "TH" for p in sorted((ROOT / "tasks").glob(f"{k}?.json"))}
HC._EXPECTED.update({t: v["expected"] for t, v in TASKS.items()})      # the original check knows T1-T4 only
SLUG = {**B.TASK_SLUG, "H1": "H1-stack-machine", "H2": "H2-modular-algebra", "H3": "H3-side-effects", "H4": "H4-shortest-paths"}
SHORT = {**B.TASK_SHORT, "H1": "H1 Stack machine", "H2": "H2 Modular algebra", "H3": "H3 By-name side effects", "H4": "H4 Shortest paths"}
MODELS = [("opus-5.5", "claude-opus-5-5", "Opus 5.5"), ("sonnet-5.5", "claude-sonnet-5-5", "Sonnet 5.5"), ("haiku-5.5", "claude-haiku-5-5", "Haiku 5.5")]
LANGS = [("algol", "", "ALGOL 60"), ("tarn", "-tarn", "Tarn"), ("velm", "-velm", "Velm")]
COND = {**B.COND,
        "A_velm": ("A-Velm", "one answer", "the Velm notes only (keywords listed, but not what they mean)"),
        "C_velm": ("C-Velm", "one answer", "the Velm report + Velm notes, one answer"),
        "E_velm": ("E-Velm", "tool", "the Velm notes + the tool, no report"),
        "F_velm": ("F-Velm", "tool", "the Velm report + notes + the tool")}
ORDER = list(COND)
TEXT = {**B.STAGE_TEXT, "translate": "rejected by the translator", "ran_ok": "ran, output correct", "ran_wrong": "ran, output not (yet) correct"}
LANG = lambda cond: "tarn" if cond.endswith("_tarn") else "velm" if cond.endswith("_velm") else "algol"
EXT = {"algol": "alg", "tarn": "tarn", "velm": "velm"}
NAME = {"algol": "ALGOL 60", "tarn": "Tarn", "velm": "Velm"}


class Attempt:
    def __init__(self, r):
        self.r, self.model, self.cond, self.task, self.sample = r, r["model"], r["cond"], r["task"], r["sample"]
        self.dir = RUN / self.model / self.cond / self.task / f"s{self.sample}"
        self.id, self.lang, self.tool = f"{self.cond}-s{self.sample:02d}", LANG(self.cond), COND[self.cond][1] == "tool"
        self.title = next(m[2] for m in MODELS if m[1] == self.model)
        self.rounds, self.conv = [], json.loads((self.dir / "transcript.json").read_text())

    @property
    def status(self):
        src = B.rd(self.dir / f"r{self.r['round']}" / "prog.alg")
        fake = self.r["stage"] == "ok" and (not HC.CONTROL.search(src) or HC.answer_in_source(src, self.task))
        return "hardcoded" if fake else self.r["stage"]

    def final_dir(self):
        return self.dir / f"r{self.r['round']}"

    def steps(self):
        if not self.tool:
            return [("Answer" if r["round"] == 0 else f"Repair round {r['round']}", self.dir / f"r{r['round']}", r["stage"]) for r in self.rounds]
        out = []
        for i, st in enumerate(self.r["call_stages"], 1):
            d = self.dir / "calls" / f"c{i:02d}"
            if st == "ran":
                st = "ran_ok" if B.numbers_check(B.head_tail(d / "run.out"), TASKS[self.task])[2] else "ran_wrong"
            out.append((f"Tool call {i}", d, st))
        return out + [("Final answer", self.dir / "r0", self.r["stage"])]


def program(d, lang):
    return B.rd(d / f"prog_{lang}.txt") if lang != "algol" else B.rd(d / "prog.alg")


def analysis(a, d, st):
    """(what it is, pitfalls) from the original report's own checks; they read the ALGOL that MARST compiled."""
    alg, code = B.rd(d / "prog.alg"), program(d, a.lang)
    if not code and not alg:
        why = "the replies used up the output limit before the program was complete" if a.r["hit_output_limit"] else "no code block"
        return "no program", [f"no program in the reply: {why}"]
    if not alg:
        msg = B.rd(d / "translator.log").strip().splitlines()
        return f"{code.count(chr(10)) + 1} lines", [f"rejected by the {NAME[a.lang]} translator: `{(msg or ['?'])[0][:140]}`"]
    pits = [p.replace("instead of Tarn", f"instead of {NAME[a.lang]}") for p in B.pitfalls(TASKS[a.task], alg, d, st)]
    return B.what_it_is(a.task, alg), pits


def step_section(a, label, d, st, files):
    code, out = program(d, a.lang), [f"## {label}: {TEXT.get(st, st)}", ""]
    what, pits = analysis(a, d, st)
    out += [f"**Quick review.** *What it is:* {what}. *Main pitfalls:* {'; '.join(pits)}.", ""]
    if not code:
        return out
    out += [f"File: [{files[label]}]({a.id}/{files[label]})", "", B.fence(code, a.lang)]
    alg = B.rd(d / "prog.alg")
    if a.lang != "algol" and alg:
        out += ["<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>", "", B.fence(alg, "algol"), "</details>", ""]
    for head, text, n, c in (("Translator messages:", B.rd(d / "translator.log"), 25, 2500), ("MARST messages:", B.rd(d / "translate.log"), 25, 2500),
                             ("C compiler messages:", B.rd(d / "cc.log"), 15, 1500), ("Program output:", B.head_tail(d / "run.out", 3000, 1500), 30, 2500)):
        if text.strip():
            out += [head, "", B.fence(B.clip(text.strip(), n, c)), ""]
    return out


def attempt_page(a, cdir):
    page, r = cdir / "attempts" / f"{a.id}.md", a.r
    facts = [TEXT.get(a.status, a.status), f"time {r['wall_s']:.0f} s", f"{r['output_tokens']:,} output tokens"]
    if len(a.rounds) > 1:
        facts.append(f"{len(a.rounds)} rounds")
    if a.tool:
        facts.append(f"{len(r['call_stages'])} tool calls" + (f" (+{r['refused_calls']} refused after the limit of 15)" if r["refused_calls"] else ""))
        if not r["tool_started"]:
            facts.append("**the tool failed to start**, so nothing could be tested")
    if r["hit_output_limit"]:
        facts.append("a reply reached the 32,768-token limit and was continued automatically")
    files = {}
    for label, d, st in a.steps():
        code = program(d, a.lang)
        if code:
            n = "".join(c for c in label if c.isdigit())
            stem = "final" if label == "Final answer" else "answer" if label == "Answer" else ("call" if label.startswith("Tool") else "repair") + f"{int(n):02d}"
            files[label] = f"{stem}.{EXT[a.lang]}"
            B.write(page.parent / a.id / files[label], code)
            if a.lang != "algol" and (d / "prog.alg").exists():
                B.write(page.parent / a.id / f"{stem}.alg", B.rd(d / "prog.alg"))
    L = [f"# {SHORT[a.task]} · {a.title} · {a.cond} · sample {a.sample}", "",
         f"[Back to the cell](../README.md) · [Exact prompt](../prompts/{a.cond}.txt) · [Reasoning summary]({a.id}.reasoning.md)"
         + (f" · [Program files]({a.id}/)" if files else ""), "", f"**Result:** {' · '.join(facts)}", "",
         f"Condition {COND[a.cond][0]}: {COND[a.cond][2]}. Batch `{r['batch']}`.", ""]
    if not a.tool:
        for i, (label, d, st) in enumerate(a.steps()):
            if i:
                p, pst = a.steps()[i - 1][1], a.steps()[i - 1][2]
                ev = {"stage": pst, "log": B.rd(p / "translate.log") + B.rd(p / "cc.log") if pst in ("translate", "cc") else B.head_tail(p / "run.out", 2000, 2000),
                      "stdout": B.stdout_part(B.head_tail(p / "run.out", 3000, 2000))}
                L += [f"### Repair message sent to the model before round {i}", "", "(Rebuilt with the original harness's `feedback_message` from the stored logs.)", "",
                      B.fence(B.clip(B.H.feedback_message(ev), 60, 4000)), ""]
            L += step_section(a, label, d, st, files)
            if B.rd(d / "reply.md").strip():
                L += ["<details><summary>The model's whole reply (text around the code)</summary>", "", B.fence(B.clip(B.rd(d / "reply.md"), 400, 20000), "markdown"), "</details>", ""]
    else:
        L += ["## The conversation", "", "The first message is the prompt (linked above). Every program the model sent to the tool is shown with a quick review, "
              "followed by what the tool answered (exactly what the model saw).", ""]
        steps, msgs = {x[0]: x for x in a.steps()}, a.conv["messages"]
        last = max((i for i, m in enumerate(msgs) if m["role"] == "assistant"), default=-1)
        for i, m in enumerate(msgs):
            if m["role"] == "assistant" and i != last and m["content"].strip():
                L += ["**Model:**", "", "> " + B.clip(m["content"], 25, 2500).replace("\n", "\n> "), ""]
            elif m["role"] == "tool":
                if m.get("call"):
                    L += step_section(a, *steps[f"Tool call {m['call']}"], files)
                L += ["**Tool answered:**", "", B.fence(B.clip(m["content"], 40, 3000)), ""]
            elif m["role"] == "user":
                L += [f"**Harness:** {m['content']}", ""]
        L += step_section(a, *steps["Final answer"], files)
        if B.rd(a.dir / "r0" / "reply.md").strip():
            L += ["<details><summary>The model's whole final reply</summary>", "", B.fence(B.clip(B.rd(a.dir / "r0" / "reply.md"), 400, 20000), "markdown"), "</details>", ""]
    B.write(page, "\n".join(L))
    R, call = [f"# Reasoning summary of {a.title} · {a.cond} · {a.task} · sample {a.sample}", "",
               "The summary of the model's reasoning, as returned by Claude Code, unedited. The full reasoning is not available.", ""], 0
    for t, blocks in enumerate(a.conv["thinking"]):
        R += [f"## Turn {t}", ""]
        for b in blocks:
            call += b is None
            R += [f"*(tool call {call})*" if b is None else b, ""]
        if not blocks:
            R += ["(no summary was returned)", ""]
    B.write(page.parent / f"{a.id}.reasoning.md", "\n".join(R))


def verdict(atts):
    velm = atts[0].lang == "velm"                      # the no-report conditions are controls, so they don't count here
    atts = [a for a in atts if a.cond in ("C_velm", "F_velm")] if velm else atts
    ok, n = sum(a.status == "ok" for a in atts), len(atts)
    w = "all correct" if ok == n else "mostly correct" if ok / n >= .75 else "mixed" if ok / n >= .4 else "mostly wrong" if ok else "none correct"
    return f"With the report: {w}" if velm else w.capitalize()


def per_cond(atts):
    return " · ".join(f"{COND[c][0]} {sum(a.status == 'ok' for a in aa)}/{len(aa)}{no_tool(aa)}" for c in ORDER if (aa := [a for a in atts if a.cond == c]))


def no_tool(aa):
    """A mark for counts that include attempts in which the compiler tool didn't start."""
    return " †" if any(a.tool and not a.r["tool_started"] for a in aa) else ""


def compact(a):
    ab = {**B.ABBR, "ran_wrong": "ran", "ran_ok": "ok"}
    seq = [ab.get(s, s) for _, _, s in a.steps()]
    if a.tool:
        seq[-1] = "final " + ab.get(a.status, a.status)
    out = []
    for s in seq:
        if out and out[-1][0] == s:
            out[-1][1] += 1
        else:
            out.append([s, 1])
    return " → ".join(s + (f"×{n}" if n > 1 else "") for s, n in out)


def cell_page(cid, title, task, atts):
    cdir = OUT / SLUG[task] / cid
    shutil.rmtree(cdir, ignore_errors=True)
    lang = atts[0].lang
    L = [f"# {SHORT[task]} × {title}", "", f"[Report](../../README.md) · [Task](../README.md) · [Model](../../models/{cid}.md) · [Log](log.txt) · [Prompts](prompts/)", "",
         f"**{verdict(atts)}** ({per_cond(atts)})", "", "## Results per condition", "",
         "| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |", "|---|---|---|---|---|---|---|"]
    for c in [c for c in ORDER if any(a.cond == c for a in atts)]:
        aa = [a for a in atts if a.cond == c]
        st = Counter(a.status for a in aa)
        L.append(f"| {COND[c][0]} `{c}` | {COND[c][2]} | {st['ok']}/{len(aa)}{no_tool(aa)} | {st['hardcoded'] or ''} | "
                 f"{', '.join(f'{TEXT.get(k, k)} {v}' for k, v in st.most_common() if k not in ('ok', 'hardcoded')) or '–'} | "
                 f"{statistics.median(a.r['wall_s'] for a in aa):.0f} s | [{c}.txt](prompts/{c}.txt) |")
        B.write(cdir / "prompts" / f"{c}.txt", (RUN / "prompts" / c / f"{task}.txt").read_text(encoding="utf-8"))
    B.write(cdir / "prompts" / "README.md", PROMPTS)
    rank = lambda a: (a.status != "ok", -(a.r["matched"] or 0), ORDER.index(a.cond), len(a.r["call_stages"]), program(a.final_dir(), lang).count("\n") or 9999, a.sample)
    best = min(atts, key=rank)
    code, (what, pits) = program(best.final_dir(), lang), analysis(best, best.final_dir(), best.r["stage"])
    why = ("the first correct program by the original report's ranking: least help, fewest tool calls, shortest" if best.status == "ok"
           else "no correct program; this is the closest miss")
    if no_tool(atts):
        L += ["", f"† The tool failed to start in {', '.join(a.id for a in atts if a.tool and not a.r['tool_started'])}; see [method](../../method.md#what-was-redone-or-left-out)."]
    L += ["", "## Best program", "", f"From [{best.id}](attempts/{best.id}.md): {TEXT.get(best.status, best.status)} ({why})."
          + (f" File: [best.{EXT[lang]}](best.{EXT[lang]})" if code else ""), "", f"*What it is:* {what}.", "", f"*Automatic checks:* {'; '.join(pits)}.", ""]
    if code:
        B.write(cdir / f"best.{EXT[lang]}", code)
        L += [B.fence(code, lang)]
        ro = B.stdout_part(B.head_tail(best.final_dir() / "run.out", 2000, 500)).strip()
        L += ["Output:", "", B.fence(B.clip(ro, 40, 1500)), ""] if ro else []
    L += ["## Every attempt", "", "Steps: `tr` = rejected by the translator or MARST, `cc` = C compile error, `rt-err` = runtime error, `wrong` = wrong output, `ok` = correct, "
          "`none` = no program; for tool calls `ran` = compiled and ran, output not (yet) the expected one (often a small test program). The quick review is about the final program.", "",
          "| Attempt | Result | Steps | What the final program is | Main pitfalls | Cause of failure |", "|---|---|---|---|---|---|"]
    for a in sorted(atts, key=lambda a: (ORDER.index(a.cond), a.sample)):
        attempt_page(a, cdir)
        what, pits = analysis(a, a.final_dir(), a.r["stage"])
        why = CAUSES.get((a.model, a.cond, a.task, a.sample), "") if a.status != "ok" else ""
        L.append(f"| [{a.id}](attempts/{a.id}.md) | {TEXT.get(a.status, a.status)} | {B.cellsafe(compact(a))} | {B.cellsafe(what)} | {B.cellsafe('; '.join(pits[:3]))} | {B.cellsafe(why)} |")
    B.write(cdir / "log.txt", "".join(f"[{a.model} {a.cond} {a.task} s{a.sample}] {a.r['stage']:12} ok={a.status == 'ok'} tokens={a.r['output_tokens']} "
                                      f"tool_calls={a.r['tool_calls']} {a.r['wall_s']}s batch={a.r['batch']}\n" for a in sorted(atts, key=lambda a: (ORDER.index(a.cond), a.sample))))
    B.write(cdir / "README.md", "\n".join(L) + "\n")


def task_page(task, cells):
    t, ref = TASKS[task], B.rd(ROOT / "tasks" / "reference" / f"{task}.alg")
    velm = B.rd(ROOT / "tasks" / "reference" / "velm" / f"{task}.velm")
    B.write(OUT / SLUG[task] / "reference.alg", ref), B.write(OUT / SLUG[task] / "reference.velm", velm)
    L = [f"# {SHORT[task]}: {t['title']}", "", "[Report](../README.md)" + (f" · [The same task with the local models](../../report/{SLUG[task]}/README.md)" if task[0] == "T" else ""), "",
         f"**What it tests:** {t['feature'].rstrip('.')}.", "", "## Results", "", "| Model and language | Result | Correct per condition |", "|---|---|---|"]
    L += [f"| [{title}]({cid}/README.md) | **{verdict(atts)}** | {per_cond(atts)} |" for (tk, cid, title), atts in cells.items() if tk == task]
    L += ["", "## The task, exactly as the models got it", "", B.fence(t["prompt"].strip(), "text"), "## Expected output", "",
          B.fence(" ".join(f"{v:g}" if isinstance(v, float) else str(v) for v in t["expected"])),
          "Numbers are compared in order, real numbers to a relative 1e-6; text between them is ignored.", "", "## Reference solutions", "",
          "The models never saw them. Both were checked with the same compiler.", "", "ALGOL 60 ([reference.alg](reference.alg)):", "", B.fence(ref, "algol"),
          "Velm ([reference.velm](reference.velm)):", "", B.fence(velm, "velm")]
    B.write(OUT / SLUG[task] / "README.md", "\n".join(L))


def model_page(cid, title, atts):
    conds = [c for c in ORDER if any(a.cond == c for a in atts)]
    L = [f"# {title}", "", "[Report](../README.md)", "", f"**Model:** `{atts[0].model}`, run through Claude Code at `medium` effort (see [method](../method.md)).", "",
         "## Correct programs per task and condition", "", "| Task | " + " | ".join(COND[c][0] for c in conds) + " |", "|---|" + "---|" * len(conds)]
    f = lambda aa: f"{sum(a.status == 'ok' for a in aa)}/{len(aa)}{no_tool(aa)}" if aa else "–"
    for t in TASKS:
        ta = [a for a in atts if a.task == t]
        if ta:
            L.append(f"| [{SHORT[t]}](../{SLUG[t]}/{cid}/README.md) | " + " | ".join(f([a for a in ta if a.cond == c]) for c in conds) + " |")
    L += ["", "Conditions: " + "; ".join(f"**{COND[c][0]}** {COND[c][2]}" for c in conds) + ".", ""]
    cats, acc, n = Counter(), Counter(), 0
    for a in atts:
        for _, d, _ in a.steps():
            src = B.rd(d / "prog.alg")
            n += bool(src or program(d, a.lang))
            if (d / "translator.log").exists():
                cats[f"rejected by the {NAME[a.lang]} translator (first message only)"] += 1
            for k, rx in B.ACCENT.items():
                if src and B.re.search(rx, B.strip_strings_comments(src), B.re.M):
                    acc[B.ACCENT_LABEL[k]] += 1
            for l in B.rd(d / "translate.log").splitlines():
                if ": error:" in l and "detected on the" not in l:
                    cats[next((lab for rx, lab in B.MARST_PITFALL if B.re.search(rx, l.split("error:", 1)[1])), "other")] += 1
    L += [f"## What goes wrong (all {n} programs it wrote, including tool-call tests and repairs)", "", "| Compiler error kind | Errors |", "|---|---|"]
    L += [f"| {B.cellsafe(k)} | {v} |" for k, v in cats.most_common(10)] or ["| none | |"]
    L += ["", "| Borrowed from other languages | Programs |", "|---|---|"] + ([f"| {B.cellsafe(k)} | {v} |" for k, v in acc.most_common(10)] or ["| none | |"])
    B.write(OUT / "models" / f"{cid}.md", "\n".join(L) + "\n")


def wilson(k, n, z=1.96):
    p, d = k / n, 1 + z * z / n
    m, h = (p + z * z / (2 * n)) / d, z * sqrt(p * (1 - p) / n + z * z / (4 * n * n)) / d
    return f"{100 * max(0, m - h):.0f}–{100 * min(1, m + h):.0f}%"


PROMPTS = (Path(__file__).parent / "prompts_readme.md").read_text()
CAUSES = {}


def main():
    recs = [json.loads(l) for l in (RUN / "results.jsonl").read_text().splitlines()]
    rounds = defaultdict(list)
    for r in recs:
        rounds[r["model"], r["cond"], r["task"], r["sample"]].append(r)
    atts = []
    for k, rr in rounds.items():
        a = Attempt(next(r for r in rr if r["final"]))
        a.rounds = sorted(rr, key=lambda r: r["round"])
        atts.append(a)
    mid = {"velm": MODELS[0][1], "hard": MODELS[0][1], "pilot": MODELS[0][1], "sonnet": MODELS[1][1], "hard-sonnet": MODELS[1][1], "haiku": MODELS[2][1], "hard-haiku": MODELS[2][1]}
    for x in csv.DictReader(open(OUT / "data" / "failures.csv")):
        CAUSES[mid[x["run"]], x["cond"], x["task"], int(x["sample"].lstrip("s"))] = f"{x['cause']}: {x['evidence']}"
    missing = [a.id for a in atts if a.status != "ok" and (a.model, a.cond, a.task, a.sample) not in CAUSES]
    assert not missing, missing
    cells = {}
    for mcid, model, mt in MODELS:
        for lang, suf, ln in LANGS:
            col = [a for a in atts if a.model == model and a.lang == lang]
            title = mt if lang == "algol" else f"{mt} in {ln}"
            for t in TASKS:
                ta = [a for a in col if a.task == t]
                if ta:
                    cells[t, mcid + suf, title] = ta
                    cell_page(mcid + suf, title, t, ta)
            model_page(mcid + suf, title, col)
    for t in TASKS:
        task_page(t, cells)
    with open(OUT / "data" / "attempts.csv", "w", newline="", encoding="utf-8") as fh:
        w = csv.writer(fh)
        w.writerow(["run", "model", "condition", "task", "sample", "status", "steps", "wall_s", "output_tokens", "tool_calls", "what_it_is", "refused_calls", "tool_started", "hit_output_limit", "list_price_usd"])
        for a in sorted(atts, key=lambda a: (a.model, ORDER.index(a.cond), a.task, a.sample)):
            w.writerow([a.r["batch"], a.model, a.cond, a.task, a.sample, a.status, compact(a), a.r["wall_s"], a.r["output_tokens"], a.r["tool_calls"],
                        analysis(a, a.final_dir(), a.r["stage"])[0], a.r["refused_calls"], a.r["tool_started"], a.r["hit_output_limit"], round(a.r["cost_usd"], 4)])
    L = []
    for lang, suf, ln in LANGS:
        L += [f"### {ln}", "", "| Task | " + " | ".join(m[2] for m in MODELS) + " |", "|---|---|---|---|"]
        for t in TASKS:
            row = []
            for mcid, _, mt in MODELS:
                ta = next((v for (tk, cid, _), v in cells.items() if tk == t and cid == mcid + suf), None)
                row.append(f"[**{verdict(ta)}**]({SLUG[t]}/{mcid + suf}/README.md)<br><sub>{per_cond(ta)}</sub>" if ta else "not run")
            if row != ["not run"] * 3:
                L.append(f"| [{SHORT[t]}]({SLUG[t]}/README.md) | " + " | ".join(row) + " |")
        L.append("")
    L += ["### Totals per condition (95% Wilson interval)", "", "| Model | Tasks | Condition | Correct | Interval |", "|---|---|---|---|---|"]
    for _, model, mt in MODELS:
        for k in "TH":
            for c in ORDER:
                aa = [a for a in atts if a.model == model and a.cond == c and a.task[0] == k]
                if aa:
                    ok = sum(a.status == "ok" for a in aa)
                    L.append(f"| {mt} | {k}1–{k}4 | {COND[c][0]} | {ok}/{len(aa)}{no_tool(aa)} | {wilson(ok, len(aa))} |")
    i = L.index("### Totals per condition (95% Wilson interval)")
    front = (OUT / "_src" / "README.md").read_text(encoding="utf-8")
    B.write(OUT / "README.md", front.replace("{{MATRIX}}", "\n".join(L[:i]).strip()))
    L = L[i:]
    L += ["", "† The compiler tool failed to start in one or two of these attempts; see [method](method.md#what-was-redone-or-left-out)."]
    B.write(OUT / "tables.md", "# Result tables\n\n[Report](README.md)\n\nGenerated by `scripts/claude/build_report.py`.\n\n" + "\n".join(L) + "\n")
    print(len(atts), "attempts,", len(cells), "cells,", Counter(a.status for a in atts))


if __name__ == "__main__":
    main()
