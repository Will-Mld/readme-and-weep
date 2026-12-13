# Method

[Report](../README.md)

## The language and the texts the models get

- **ALGOL 60**, as defined by the *Revised Report on the Algorithmic Language ALGOL 60* (1963). It was converted
  from the masswerk.at HTML edition to plain text: from the Summary to the end of the examples, without the index.
  It is about 78,000 characters, or 20,500 tokens with the notes.
- **Report without examples** (condition B): the same text without the "N.N.2 Examples" subsections and the
  closing example procedures. This tests whether the models learn from the grammar and the prose, or copy
  examples.
- **Implementation notes** (`spec/impl_notes.md`, 1,300 tokens), given in every condition. The compiler, GNU
  MARST 2.8, implements the 1976 *Modified Report*, and the publication language of the report (bold keywords,
  ×, ÷, ≤, ¬ …) has to be typed somehow. The notes cover:
  - how to type the symbols: `begin`, `%` for ÷, `<=`, `!` for ¬, `&`, `|`, and so on;
  - the input/output procedures (`outinteger`, `outreal`, `outstring` …), which the report leaves undefined;
  - the Modified Report rules MARST enforces: every formal parameter must be specified, labels must be
    identifiers, own arrays need constant bounds, and the file must end with a newline.
- **Known gap in the notes.** MARST also refuses a subscripted variable as a `for` loop variable
  (`for p[k] := …`). The Revised Report's grammar allows it (`for <variable> :=`), and the notes don't mention the
  restriction. gpt-oss hit this once (T3, condition D, sample 2, first answer) and fixed it in the repair round.

## Tasks

| Task | What is asked | ALGOL feature it needs | Why the answer can't be remembered |
|---|---|---|---|
| [T1](T1-jensen-sum/README.md) | one generic summation procedure, four sums including a nested double sum over two arrays | call by name (Jensen's device), or procedure parameters | the arrays and sums are made up |
| [T2](T2-man-or-boy/README.md) | Knuth's man-or-boy function, described in words, printed for k = 0..10 | nested procedures, name parameters, a local procedure that sets the enclosing procedure's result | unusual start values (2, -3, 1, -1, 4) instead of Knuth's (1, -1, -1, 1, 0) |
| [T3](T3-n-queens/README.md) | the number of n-queens solutions for n = 1..10, by recursive backtracking | recursion, Boolean arrays, arrays with computed bounds | it **can** be remembered: this is how we caught hard-coding |
| [T4](T4-own-and-sort/README.md) | a random generator keeping its state inside the function, and a sort taking the comparison as a parameter; sort 20 numbers two ways | `own` variables, procedure parameters, no `mod` operator | the generator's numbers are specific |

The reference solutions (`tasks/reference/`) were written with full knowledge of ALGOL 60 and pass the same
checks. The models never saw them.

## Conditions

| Id | The model gets | Answers |
|---|---|---|
| A `A_notes` | implementation notes only: tests what the model already knows | one |
| B `B_spec_noex` | report without examples + notes | one |
| C `C_spec_full` | full report + notes | one |
| D `D_feedback` | as C; after a failed answer, up to 3 repair rounds with the compiler or runtime messages (never the expected values) | up to 4 |
| E `E_agent_notes` | notes + a `compile_and_run` tool | tool calls, then one final program |
| F `F_agent_spec` | full report + notes + the tool | tool calls, then one final program |
| C-Tarn `C_tarn` | as C, in the disguised language Tarn | one |
| F-Tarn `F_tarn` | as F, in Tarn | tool calls, then one final program |

**The tool (E, F, F-Tarn):**
- The tool translates, compiles and runs a program. It returns the compiler's messages, or what the program
  printed. It never says whether the output is right.
- The model may call it up to 15 times within 75 minutes, also for small experiments of its own.
- The model must test at least once before its final answer. An untested final answer gets one reminder.
- A Markdown fence or a stray `algol` label around a program sent to the tool is stripped. That is a formatting
  slip, not a language error.
- MARST's `inline` extension, which embeds raw C, is refused.

## Settings

| | One answer and repair (A–D, C-Tarn) | Tool (E, F, F-Tarn) |
|---|---|---|
| Ollama `num_ctx` | 49,152 (notes only), 65,536 (with the report) | 65,536 (notes only), 81,920 (with the report) |
| `num_predict` (output tokens: reasoning + answer) | 32,768 per reply | 20,480 per turn |
| `think` | true (each model's default reasoning level) | true |
| Seed | 1000 × sample + 17 | 1000 × sample + 17 |
| Temperature etc. | the model's defaults | the model's defaults |
| Samples per task | 3 | 2; qwen4 10; F-Tarn 4 |
| Program limits | 20 s (T2 30 s, T3 60 s) | the same, plus 2 GB memory and 50 MB output |

There was no system prompt. The prompt is the report (if any), the notes, the task and the output rules. Every
cell has the exact prompts in its `prompts/` folder.

## Scoring

- **Correct:** MARST translates the program, gcc compiles it, it runs within the time limit, and the numbers it
  prints match the expected ones in order. Real numbers are compared with a relative tolerance of 1e-6, and text
  between the numbers is ignored.
- **Hard-coded:** the right numbers, but not computed, so not counted as correct (`scripts/hardcode_check.py`).
  Either case counts:
  - a program with no loop, procedure or jump;
  - a program that contains every expected value (at least 2 of them, |v| ≥ 3) as a literal.
- **Other outcomes, in order of how far the program got:**
  - wrong output;
  - runtime error;
  - time limit;
  - C compile error (rare);
  - rejected by MARST;
  - no program (the reply had no code, usually because the output budget ran out during reasoning).
- **Verdict words in the matrix** (computed by `scripts/build_report.py`):

  | Verdict | When |
  |---|---|
  | **Super** | at least 80% correct with the tool, and at least one correct program in one answer |
  | **Good, with a compiler** | at least 70% with the tool |
  | **With caveat: about 1 in N** | 30–70% with the tool |
  | **Rarely** | below 30% with the tool, more than one correct program |
  | **Lucky once** | exactly one correct program in all conditions |
  | **Complete failure** | none correct ("only fake passes" if some were hard-coded) |

  "so far" marks a cell whose runs are not finished.

## The disguised language "Tarn"

- **What changes:**
  - all 24 word symbols are renamed: `begin` → `ova`, `procedure` → `mib`, `integer` → `kam`, `if` → `zu` …;
  - so are the I/O procedures: `outinteger` → `emitn` …;
  - the report is scrubbed of its history, authors, title and every "ALGOL";
  - the build fails if any ALGOL or MARST name is left (`scripts/disguise.py`).
- **Compiling:**
  - a Tarn program is translated word by word to ALGOL 60 and compiled by MARST;
  - MARST's messages are translated back into Tarn words, and "MARST" becomes "the translator";
  - everything sent to the model is checked for ALGOL and MARST names.
- **Leaks:** an ALGOL word written from memory (`begin` instead of `ova`) is not a keyword in Tarn. It fails as an
  unknown identifier, as it would in a real unfamiliar language, and is counted.
- **Limitation:** only the vocabulary is hidden. The grammar, `:=`, call by name and the report's chapter layout
  are ALGOL's, and the model recognises them (see [findings](findings.md)).

## What was redone, and why

- **One-answer budget raised from 16k to 32k tokens** (2026-12-09). gpt-oss spent all 16k thinking about T2
  and never answered. Those 3 answers are kept in `runs/pilot1/_superseded_16k`.
- **Tool protocol tightened** (2026-12-11):
  - the problem: gpt-oss gave final answers without ever testing them, and lost calls to a stray `algol` label
    line;
  - the fix: the must-test rule and the label stripping;
  - the 3 old attempts are in `runs/_superseded_agent1_v1`.
- **One attempt rerun** (2026-12-11):
  - qwen4 / E / T2 / sample 2 was hit by a 67-minute laptop suspend, which also broke CUDA;
  - it was rerun after the run finished;
  - the original is in `runs/_superseded_agent1_suspend`.
- **More samples for qwen4 in E and F** (2026-12-12): samples 3–10, to tell whether its 5/8 vs 7/8 difference
  was real. It wasn't (32/40 vs 31/40).

## Limitations

- **Small samples.**
  - 3 per task in the one-answer conditions; 2 (qwen4: 10) with the tool.
  - Differences of one or two programs between cells mean nothing.
  - Only qwen4's E vs F comparison (40 vs 40) is statistically meaningful.
- **One implementation.** MARST implements the Modified Report, not the Revised Report the models read. The
  notes bridge the gap, with the one known hole above.
- **Famous tasks.** Man or boy and n-queens are well known, and the models know them. T2's start values prevent
  remembering its answer. T3's answer can be remembered, which is how the hard-coding showed up.
- **Prior knowledge.**
  - None of the models is ALGOL-naive. qwen4 clearly knows the language; gpt-oss and flint know it vaguely.
  - "From the spec alone" is therefore always "from the spec plus whatever the model already knew".
  - Tarn shows that renaming does not remove that knowledge.
- **One machine, one run.** There is one seed per sample. Ollama's defaults apply (temperature 1, the models'
  own top-p/top-k), so a rerun gives different programs.
