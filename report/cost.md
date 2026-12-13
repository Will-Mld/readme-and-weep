# Cost

[Report](../README.md)

Assumption: the laptop draws **150 W** in all while it works (the GPU alone about 40–50 W), and electricity costs **EUR 0.30/kWh**; francs at 1 EUR = 0.926 CHF (change with `--watts` / `--eur-per-kwh` / `--chf-per-eur`).

| Run | Records | Model time |
|---|---|---|
| `_superseded_agent1_suspend` | 1 | 2.0 h |
| `_superseded_agent1_v1` | 3 | 0.7 h |
| `agent1` | 112 | 36.0 h |
| `agent1_smoke` | 3 | 0.2 h |
| `agent_test` | 1 | 0.5 h |
| `disguise1` | 28 | 16.2 h |
| `pilot1` | 226 | 40.0 h |
| **all** | | **95.7 h** |

- Model time (sum of the time every attempt took, including test runs and attempts that were later redone): **95.7 h** → **14.4 kWh** → **EUR 4.31 / Fr. 3.99**.
- Calendar time from the first run to the latest result: 98 h (14.7 kWh, EUR 4.42 / Fr. 4.09 if the laptop is counted the whole time).
- Not included: the electricity for building the setup.

## Claude

The experiment was built, run and written up with Claude: **Opus 5.5 at xhigh effort**, on a **Claude Pro
subscription at USD 20/month**. Claude helped design the setup, wrote the harness and scripts, drove the runs
on the laptop, and wrote the generated pages and the code reviews. The work took about five days of that
subscription.
