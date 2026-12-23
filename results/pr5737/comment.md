<!-- pairrun -->
## pairrun · ❔ 3 inconclusive · ✅ 22 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | home | Server CPU | 245 ms | 255 ms | +8% (+19 ms) (−6% … +20%) | Inconclusive |
| ❔ | app | TTFB | 5 ms | 5 ms | +7% (±0 ms) (−2% … +16%) | Inconclusive |
| ❔ | app | Server CPU | 715 ms | 720 ms | +4% (+25 ms) (−3% … +11%) | Inconclusive |

ℹ️ LCP in "home" fell with run order on PR only (τ −0.43), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ TTFB in "home" fell with run order on base only (τ −0.44), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ FCP in "app" fell with run order on base only (τ −0.44), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ TTFB in "app" fell with run order on PR only (τ −0.41), not on base: likely PR's own behaviour, such as something that grows with each run.

<details><summary>22 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | +1% (+2 ms) (−4% … +6%) | 7.7% |
| ✅ | home | CLS | ±0.000 (−0.007 … +0.009) | 0.020 |
| ✅ | home | FCP | +2% (+3 ms) (−5% … +9%) | 10.0% |
| ✅ | home | TTFB | +2% (±0 ms) (−6% … +10%) | 12.4% |
| ✅ | home | Main-thread CPU | +1% (+1 ms) (−1% … +2%) | 5.0% |
| ✅ | home | Requests in all | 56, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 11, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | app | LCP | ±0% (+3 ms) (−4% … +6%) | 9.4% |
| ✅ | app | CLS | ±0.000 (±0.000 … +0.001) | 0.020 |
| ✅ | app | FCP | +2% (+6 ms) (−1% … +6%) | 10.0% |
| ✅ | app | Main-thread CPU | +1% (+3 ms) (−1% … +3%) | 5.0% |
| ✅ | app | Requests in all | 165–166 → 165–166, varies between runs | any change in every run |
| ✅ | app | Queries in all | 38–41 → 38–41, varies between runs | +5 queries or +20% in a step, in every run |
| ✅ | users | LCP | +1% (+1 ms) (−5% … +7%) | 9.0% |
| ✅ | users | CLS | ±0.000 (−0.003 … +0.016) | 0.020 |
| ✅ | users | FCP | +1% (+1 ms) (−5% … +7%) | 10.0% |
| ✅ | users | TTFB | +2% (±0 ms) (−10% … +13%) | 18.6% |
| ✅ | users | Main-thread CPU | −1% (−2 ms) (−3% … +1%) | 5.0% |
| ✅ | users | Server CPU | −5% (−10 ms) (−15% … +13%) | 21.9% |
| ✅ | users | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | users | Queries in all | 3, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | home | Memory growth | ±0.0 MB/loop (±0.0 … ±0.0); base ±0.0 MB/loop, PR ±0.0 MB/loop | 0.5 MB/loop |
</details>

<details><summary>How this was measured</summary>

30 pairs (checked at 20 and 30: every blocking metric decided), alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V74 80-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 161.0.8219.4.
All flows ran: there's no flow coverage for this merge base yet (the warm workflow on the default branch records it).
Base: `4e8ceb8f03bc8b08f350b35316494d2abfce7e43` at merge base `4e8ceb8`; PR: `b94ff8fa20d209970a8e74ba87e0d35aea1ef051` at `b94ff8f`. Started with plain commands; the side not being measured was paused.
Server spans: h2database queries from OpenTelemetry (the app's own OpenTelemetry).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Memory: "home" looped 6 times in one page (back to its start page through the app's own links), 5 runs per side; after each loop, garbage collection, then the JS heap. Growth per loop is the slope over loops 2–6; it warns when the PR grows more than base, significantly and by at least 0.5 MB per loop, and never blocks.
The diagnostic runs also recorded CPU profiles (a sample every 250 µs, browser and Node server). A function counts as slower when both PR runs spent more time in it than both base runs, by at least 5 ms and 20%; it explains a CPU result but never decides one. Those runs record coverage too, which keeps V8 from optimizing, so a function's times there are larger than in the timed runs: compare base's with the PR's.
Database queries are counted per flow step from the server spans above (and from Postgres's statement log for a Postgres database); a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
A query is slower when its time per execution is at least 50% longer over the pairs (the interval's lower end) and costs at least 2 ms more per run; that warns, and blocks when Postgres's plan for it has a new full scan.
Took 8 min 31 s · raw samples: `result.json in the pairrun-results artifact`
</details>
