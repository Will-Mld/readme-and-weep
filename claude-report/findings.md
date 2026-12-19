# Findings

[Report](README.md) · [Original findings](../report/findings.md)

"Spec" means the definition of the programming language. The task itself was always described in full.

## 1. A larger model passes the whole original test

Opus 5.5: 156 of 156, including man or boy in one answer (9 of 9), which none of the local models managed.

| Condition | gpt-oss | flint-1.1 | qwen4 | Opus 5.5 | Sonnet 5.5 | Haiku 5.5 |
|---|---|---|---|---|---|---|
| A: notes, one answer | 0/12 | 0/12 | 3/12 | **12/12** | 12/12 | 8/12 |
| C: spec, one answer | 0/12 | 0/12 | 3/12 | **12/12** | 12/12 | 10/12 |
| B: spec without examples, one answer | 1/12 | 0/12 | 2/12 | **12/12** | – | – |
| D: repair rounds | 1/12 | 0/12 | 8/12 | **12/12** | – | – |
| E + F: compiler tool | 1/16 | 1/16 | 63/80 | **80/80** | – | – |
| Tarn, one answer | – | – | 0/12 | **12/12** | 12/12 | 10/12 |

This says nothing yet about learning from a spec: Opus already knows ALGOL 60, and passes with the notes alone.

## 2. With the spec, Opus follows rules that contradict what it knows

In Velm, the familiar ALGOL program is wrong. Opus on the four original tasks:

| | No compiler | Compiler tool |
|---|---|---|
| **Notes only** | 1/20 | 16/20 |
| **Spec + notes** | 19/20 | 20/20 |

On the harder tasks with the spec it got 20/20 in one answer.

- **The one miss is not the model's error.** The program names a procedure `sigma`, and MARST then generates C code that
  doesn't compile (finding 6). With another name it passes.
- **The models adapted their style.** In the 80 passing ALGOL programs for T4 and H1–H4, every one contains an expression without brackets whose
  value would change under Velm's operator rule. In the 109 passing Velm programs for the same tasks, none does:
  the models put brackets wherever the order matters.
- **Notes only is close to impossible by design:** the notes list the keywords but not their meaning, and don't say that rules changed.
  So 1/20 shows that the knowledge came from the spec. It doesn't measure how well a model can guess.

## 3. When the spec helps, and when the compiler does

| Situation | Spec | Compiler | Evidence |
|---|---|---|---|
| Strong model, known language | nothing left to gain | nothing left to gain | Opus on ALGOL: 100% in every condition |
| Weaker model, partly known language | no measurable effect | large effect | qwen4: A 3/12, C 3/12, E 32/40, F 31/40 |
| Strong model, changed language | large effect | large effect, even without the spec | Opus on Velm: table above |
| Weaker model, changed language | needed in this test | helps on top of the spec | Haiku on Velm: E 0/12 †, C 7/12, F 11/12 |

So "the spec barely matters" fits models that already know the language. When the rules were new, it mattered a lot in this test.
Two limits: the notes-only control is very hard by design, and the compiler also gives more attempts, not only feedback.

† In one of these the tool failed to start ([method](method.md#what-was-redone-or-left-out)).

## 4. What the models used the compiler for

- **Final check:** with the Velm spec, Opus ran one program per task (T1–T4), and it was already right, 20 of 20.
- **Exploring:** without the spec, Opus wrote small test programs to find out the keywords and the changed rules, about 13 per
  task ([example](T1-jensen-sum/opus-5.5-velm/attempts/E_velm-s01.md)).
- **Repair:** Haiku often fixed syntax errors after a rejected first version
  ([example](H1-stack-machine/haiku-5.5-velm/attempts/F_velm-s01.md)), and once noticed from wrong numbers that it had ignored the
  operator rule ([example](T4-own-and-sort/haiku-5.5-velm/attempts/F_velm-s01.md)).
- **It can't say whether an answer is right.** Haiku submitted two wrong programs that compiled and ran
  ([H1](H1-stack-machine/haiku-5.5-velm/attempts/F_velm-s02.md), [H4](H4-shortest-paths/haiku-5.5-velm/attempts/F_velm-s03.md)).
- **The limit of 15 runs matters.** Without the spec, Sonnet often tested one keyword per run and never ran its final program
  in any of its 12 attempts. Its 0/12 is partly a result of that limit.

## 5. Why programs failed

[`data/failures.csv`](data/failures.csv) lists all 80 failures with a cause.

- **Opus with the spec:** 1 of 80 in Velm, the compiler bug, and 0 of 124 in ALGOL and Tarn.
- **Sonnet with the spec:** 1 of 84, an array parameter declared without its type.
- **Haiku with the spec, original tasks:** 4 of 24 in ALGOL and Tarn, 6 of 24 in Velm. Causes: syntax, the new operator rule, wrong algorithms.
- **Haiku, harder tasks:** 16 of 35. In six of them a reply hit the output limit and the program was lost or incomplete. Three were not traced.

## 6. A bug in GNU MARST 2.8

A procedure named `sigma` (lower case) leads to C code that doesn't compile: `conflicting types for 'sigma_3'`. MARST seems to use
the same name internally. `Sigma` works. It appeared in three attempts here: once in a one-answer condition, where it cost the attempt, and twice (D and F) where the model
saw the error message and recovered. None of the original's results is affected.

## Answers to the original's open questions

| Question | What this adds |
|---|---|
| Would a larger model do better? | Yes: everything passes, up to about 200 lines |
| Is an updated spec enough for a model that knows the old version? | In a small version of that idea, yes: four changed rules, 39 of 40 |
| How far does a loop go on its own? | With the spec, Opus stops after about one run. Without it, 14 of 32 attempts used all 15 runs |
| A completely new language? | Still open: Velm keeps ALGOL's structure |
| Creativity with a spec? | Not tested |
