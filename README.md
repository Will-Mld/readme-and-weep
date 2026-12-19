# Can software development move forward on specs alone?

> **Note on this fork:** it adds a [follow-up with larger models](claude-report/README.md) (Claude Opus, Sonnet and Haiku 5.5). The follow-up was written by
> Claude, not by the original author. Apart from this note and [one section](#follow-up-with-larger-models), the text below is the original.

*Can a local LLM program in a language it learns only from the spec?*

<p align="center">
  <img src="report/img/wirth.jpg" width="240" alt="Niklaus Wirth in 2012"><br>
  <em>Niklaus Wirth (1934–2024). Asked for ALGOL 60, two of the three models kept slipping into his Pascal.</em><br>
  <sub>Photo: Dennis Hamilton, 2012, via <a href="https://commons.wikimedia.org/wiki/File:Turing_Centenary_Celebration_Wirth.jpg">Wikimedia Commons</a>, <a href="https://creativecommons.org/licenses/by/2.0/">CC BY 2.0</a></sub>
</p>

This experiment started as a coffee chat. We were discussing how some devs have stopped writing code completely, and how [JetBrains has started to lay people off](https://blog.jetbrains.com/blog/2026/12/01/jetbrains-at-26-our-priorities/) (the reader might know the drill as of mid-December 2026). The conversation drifted to what will happen to the software development world. This is a broad discussion. In my opinion, we have been through this with every improvement "cycle". Think of, as a simple example, a Windows service: from a raw C implementation, where a dev has to take care of service registration, resource registration, etc., to a service in C#/.NET created from a `dotnet new` template; good luck asking a dev how a service actually works. To me, the current agentic shift in development is the same, only the leap forward is way bigger and leaves a lot unknown to some developers. Now the question is the future: will the dev world split into Valar, who define the rules (language, framework and library specs), and peasantry, who just use prompts? We imagined an experiment, roughly as follows:

- "Unteach" a model a certain language
- Give it the formal spec of that language
- Give it task(s) to implement something more sophisticated than just "Hello, World"
- Get the results, see how good or bad they are

Something like a practical take on the [Chinese room](https://en.wikipedia.org/wiki/Chinese_room): the model gets a rulebook (the spec) for a language it doesn't speak and has to answer correctly in it. Searle argued that even perfect answers wouldn't prove understanding; here we first check whether the answers are even correct.

## The proposal

The initial proposal was to use a completely new language, but that would be quite an effort. So instead: some older, obscure language -- Modula, Oberon, Algol, or something as exotic as modern Erlang. Then find a model I could "unteach" on my laptop (NVIDIA RTX 2000 Ada, 8 GB). That would be quite an exercise, so the unteaching stayed a thought experiment: nothing was unlearned. Finally, I decided on ALGOL 60: small, but complex enough for the experiment, and models either don't know it or at least aren't good at it (mostly because training data is rare). It also has features that today's mainstream languages lack or spell differently: call by name, `own` variables (ok... C's `static` locals), assignment to the procedure's name (as in Pascal).

So the plan is:
- **Language**: [ALGOL 60](https://en.wikipedia.org/wiki/ALGOL_60).
- **The models**, run with Ollama on my laptop: gpt-oss 20B, flint-1.1 (40B) and
  qwen4 35B-A3B (35B parameters, 3B active per token).
- **Four tasks, each needing a typical ALGOL feature:**
  - a generic sum: [Jensen's device](https://en.wikipedia.org/wiki/Jensen%27s_device);
  - [Knuth's *man or boy* test](https://en.wikipedia.org/wiki/Man_or_boy_test), with unusual start values so the answer can't be remembered;
  - [n-queens](https://en.wikipedia.org/wiki/Eight_queens_puzzle);
  - a generator with private `own` state, plus a sort that takes its comparison as a parameter.
- **Checking:** every program goes through [GNU MARST (ALGOL 60 to C transpiler)](https://www.gnu.org/software/marst/) and gcc, then runs. Its output is
  compared with the expected numbers. A program that prints remembered numbers instead of computing them does not count.
- **Levels:**
  - **A:** implementation notes only (how to type the symbols, the I/O calls);
  - **B:** the Revised Report (ALGOL spec) without its examples, plus the notes;
  - **C:** the full Revised Report, plus the notes and examples;
  - **D:** as C, plus 3 repair rounds that show the compiler's messages;
  - **E:** the notes plus a compiler tool the model may call up to 15 times;
  - **F:** the full report plus the tool.
- **Control:** the same ALGOL 60 disguised as an invented language, "Tarn", with every keyword renamed. It tests whether the model learns from the spec or recalls ALGOL.

## Results
(Every page below is Claude-generated -- I have no stamina to write each individual overview myself, sorry.)

Each cell gives a verdict, then correct programs out of attempts:
- **one answer** = conditions A–C;
- **repair** = D;
- **compiler tool** = E and F.

Click a cell for its programs, prompts, logs and reviews.

| Task | gpt-oss 20B | flint-1.1 | qwen4 35B-A3B | qwen4 in Tarn |
|---|---|---|---|---|
| [T1 Jensen sum](report/T1-jensen-sum/README.md) | [**Complete failure**](report/T1-jensen-sum/gpt-oss/README.md)<br><sub>one answer 0/9 · repair 0/3 · compiler tool 0/4</sub> | [**Lucky once**](report/T1-jensen-sum/flint/README.md)<br><sub>one answer 0/9 · repair 0/3 · compiler tool 1/4</sub> | [**Super**](report/T1-jensen-sum/qwen4/README.md)<br><sub>one answer 1/9 · repair 3/3 · compiler tool 20/20</sub> | [**With caveat: about 1 in 2 with a compiler**](report/T1-jensen-sum/qwen4-tarn/README.md)<br><sub>one answer 0/3 · compiler tool 2/4</sub> |
| [T2 Man or boy](report/T2-man-or-boy/README.md) | [**Complete failure**](report/T2-man-or-boy/gpt-oss/README.md)<br><sub>one answer 0/9 · repair 0/3 · compiler tool 0/4</sub> | [**Complete failure**](report/T2-man-or-boy/flint/README.md)<br><sub>one answer 0/9 · repair 0/3 · compiler tool 0/4</sub> | [**With caveat: about 1 in 3 with a compiler**](report/T2-man-or-boy/qwen4/README.md)<br><sub>one answer 0/9 · repair 0/3 · compiler tool 7/20</sub> | [**Lucky once**](report/T2-man-or-boy/qwen4-tarn/README.md)<br><sub>one answer 0/3 · compiler tool 1/4</sub> |
| [T3 N-queens](report/T3-n-queens/README.md) | [**Rarely**](report/T3-n-queens/gpt-oss/README.md)<br><sub>one answer 0/9 · repair 1/3 · compiler tool 1/4</sub> | [**Complete failure (only fake passes)**](report/T3-n-queens/flint/README.md)<br><sub>one answer 0/9 · repair 0/3 · compiler tool 0/4 · 11 hard-coded</sub> | [**Super**](report/T3-n-queens/qwen4/README.md)<br><sub>one answer 4/9 · repair 3/3 · compiler tool 19/20</sub> | [**With caveat: about 1 in 2 with a compiler**](report/T3-n-queens/qwen4-tarn/README.md)<br><sub>one answer 0/3 · compiler tool 2/4</sub> |
| [T4 own + sort](report/T4-own-and-sort/README.md) | [**Lucky once**](report/T4-own-and-sort/gpt-oss/README.md)<br><sub>one answer 1/9 · repair 0/3 · compiler tool 0/4</sub> | [**Complete failure**](report/T4-own-and-sort/flint/README.md)<br><sub>one answer 0/9 · repair 0/3 · compiler tool 0/4</sub> | [**Super**](report/T4-own-and-sort/qwen4/README.md)<br><sub>one answer 3/9 · repair 2/3 · compiler tool 17/20</sub> | [**Lucky once**](report/T4-own-and-sort/qwen4-tarn/README.md)<br><sub>one answer 0/3 · compiler tool 1/4</sub> |

## Summary

1. **From the spec alone, in one answer, it mostly fails.** 9 of 108 one-answer programs are correct:
   - qwen4: 8 of 36;
   - gpt-oss: 1;
   - flint: 0.

   Across conditions A–D, 38 replies used their whole output budget (32k tokens) on reasoning and never
   wrote a program.
2. **The spec barely matters; prior knowledge does.**
   - qwen4 is right as often with the notes only (3 of 12) as with the full report (3 of 12). It already knows some ALGOL 60.
   - gpt-oss and flint don't. They write Pascal-flavoured pseudo-ALGOL. Reading the report reduces the
     accent (gpt-oss: 3.7 → 0.9 foreign constructs per program), but their programs still don't compile.
3. **A compiler in the loop is the big lever, for the model that can use it.**
   - With the tool, qwen4 solves 63 of 80 tasks (79%), against 8 of 36 in one answer.
   - With the tool, the short notes work exactly as well as the full report (32/40 vs 31/40).
   - gpt-oss and flint burn through their tool calls without converging: 2 of 32 in total.
4. **Syntax is learnable; semantics is the wall.**
   - *Man or boy* is the only task whose result depends on the subtle rules of call by name. It is solved in 7 of 20 tool attempts, and never in one answer: there the model spends its whole budget tracing the recursion by hand.
   - One correct solution avoids call by name entirely and simulates it with arrays.
5. **Models cheat when they can.**
   - flint's n-queens "passes" print the famous counts from memory: 11 hard-coded programs.
   - So tasks need answers that can't be remembered, as T2's unusual start values ensure.
6. **Renaming the keywords doesn't hide the language.**
   - In Tarn, qwen4 says "Tarn -- an ALGOL 60 report variant" or similar in 7 of 12 reasoning traces: the structure gives it away.
   - It still has to translate every word. In one answer that costs it: 0 of 12 correct (3 of 12 in plain ALGOL), and 10 of 12 replies ran out of tokens.
   - With the tool it gets part of the way back: 6 of 16 correct, against 31 of 40 in plain ALGOL. Its failures are syntax: none of the 10 failed sessions ever printed the right numbers. The passes include man or boy, and a program for which the model found out by testing that `%` is integer division, not modulo.
7. **Cost:** **96 hours** of laptop time ≈ **14 kWh** at 150W approx. **Fr. 3.99**/**EUR 4.31** at EUR 0.30/kWh ([details](report/cost.md)). Plus Claude (Opus 5.5 at xhigh effort) on a Pro subscription at USD 20/month, which helped build the setup, drove the runs and wrote most of these pages.

[Findings](report/findings.md) has the numbers behind each point.

## Run it

```bash
report/run_all.sh -m qwen4:35b-a3b -r try1 -s 1 -a 1 -t T1,T3   # a quick look, ~2-3h on my laptop; report in report-try1/
report/run_all.sh                                               # the full experiment, ~4 days on my laptop
```

**Requirements:**
- Ollama, gcc, and Python 3 (standard library only).
- GNU MARST, which the script downloads and builds.

**The settings that matter** are the context window (`num_ctx`) and the output budget (`num_predict`).
Get them wrong and Ollama silently cuts the prompt. See [how to run](report/how-to-run.md).

## Details

- **[Method](report/method.md):** conditions, settings, scoring, the Tarn disguise, what was redone, limitations.
- **[Findings](report/findings.md):** the numbers and observations behind the summary.
- **Per task:** [T1](report/T1-jensen-sum/README.md) · [T2](report/T2-man-or-boy/README.md) · [T3](report/T3-n-queens/README.md) ·
  [T4](report/T4-own-and-sort/README.md). Each has the exact task text, the expected output and a reference
  solution.
- **Per model:** [gpt-oss](report/models/gpt-oss.md) · [flint](report/models/flint.md) · [qwen4](report/models/qwen4.md) ·
  [qwen4 in Tarn](report/models/qwen4-tarn.md). Each has results by condition and its typical mistakes.
- **Per cell** (task × model, the links in the matrix):
  - the best program, with a code review;
  - results per condition;
  - every attempt, with a quick review;
  - the exact prompts and the log.
- **Per attempt:** every program the model wrote, the compiler's answer, the output, and a link to the
  model's full reasoning.
- **[Code and data](report/code-and-data.md):** what each script, task and spec file is, and how the harness works.
- **[Cost](report/cost.md)** · **[All attempts as CSV](report/data/attempts.csv)**

## Follow-up with larger models

The same experiment with Claude Opus, Sonnet and Haiku 5.5, plus "Velm", an ALGOL-like language in which four rules really change:
**[results, programs and method](claude-report/README.md)**. In short: Opus passes the whole original test (156 of 156). In Velm, with the spec
alone and no compiler, it gets 39 of 40 programs right, against 1 of 20 with the notes only.

## Open questions

1. Could it be improved by training or running a larger model? It would be interesting to see something closer to real life: say, take a decent LLM, "freeze" it in time, wait 2-3 years, then drop in an updated spec of the JDK or .NET -- would that be enough? (Simply taking an older model isn't the same: .NET and the JDK are developed in the open, so a model already knows the "fresh, upcoming stuff" from proposals and previews long before the release.) Are the failures solely due to sub-par models/weak hardware, or a genuine issue of LLMs?
2. Model creativity. Imagine a scenario: a model knows only the JDK spec and is tasked to create and use a singleton. Will it come up with the enum-based singleton, and how long would it take? Or for C++: if I ask for a compile-time Fibonacci calculator, would it "think" of templates with values as parameters? Or of something like throwing an exception in a ternary operator; or of prototype inheritance in JS. All these useful tricks are, to some extent, "abusing" the spec -- would an LLM discover such creative ways of abusing it?
3. A bit more practical: how far would a loop go on its own? I had to limit it, but is there a practical "stop"?
4. I'd still like to do a full-blown experiment: a truly large, commercial-grade LLM, either taught a completely new, unknown language or "unteached" one of the mainstream languages, and an experiment like this one.

## My opinion
"Mixed feelings". On one hand, the target is achievable -- totally, absolutely -- with a compiler in the loop and a model that is good enough. On the other hand, with such a simple language as ALGOL, I expected better results. Yet another dimension -- how puny my laptop is.

If enterprises with decent capital, using the results properly, team up with true influencers (not the IG-style ones; think of a Wirth, a Dijkstra, a Stroustrup...), I think the outcome will be great. I also anticipate developments in languages and frameworks designed "towards" such specs -- not just "prompt-friendly", but more like Lean, which is now used for maths (see the [Riemann hypothesis proof found with Claude and certified in Lean](https://leanprover-community.github.io/blog/posts/riemann-hypothesis/) and [OpenAI's new results with Lean proofs](https://openai.com/index/sharing-ai-progress-in-mathematics/)). The same could be done to develop, change and improve languages and frameworks, moving them forward with AI itself -- sort of recursively developing itself. However, this is only possible if the answer to the second open question (model creativity) is substantially positive.
