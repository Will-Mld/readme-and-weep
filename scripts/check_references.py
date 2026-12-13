#!/usr/bin/env python3
"""Run the reference solutions (tasks/reference/T*.alg) through the same evaluation as model output."""
import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from harness import ROOT, TASKS, evaluate  # noqa: E402

ok_all = True
for p in sorted(TASKS.glob("T*.json")):
    task = json.loads(p.read_text(encoding="utf-8"))
    code = (TASKS / "reference" / f"{task['id']}.alg").read_text(encoding="utf-8")
    ev = evaluate(code, ROOT / "runs" / "_reference" / task["id"], task)
    ok_all &= ev["ok"]
    print(f"{task['id']}: {ev['stage']}  matched {ev.get('matched')}/{len(task['expected'])}")
    if not ev["ok"]:
        print("   log:", (ev.get("log") or "")[:1500])
        print("   stdout:", (ev.get("stdout") or "")[:800])
print("ALL_REFERENCES_OK" if ok_all else "SOME_REFERENCES_FAILED")
