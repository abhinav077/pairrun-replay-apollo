<!-- pairrun -->
## pairrun · ❔ 4 inconclusive · ✅ 21 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | home | LCP | 228 ms | 240 ms | +1% (+3 ms) (−3% … +6%) | Inconclusive |
| ❔ | app | Server CPU | 870 ms | 850 ms | +3% (+25 ms) (−4% … +11%) | Inconclusive |
| ❔ | users | LCP | 116 ms | 124 ms | +3% (+4 ms) (±0% … +7%) | Inconclusive |
| ❔ | users | TTFB | 5 ms | 6 ms | +10% (+1 ms) (+4% … +16%) | Inconclusive |

ℹ️ TTFB in "home" fell with run order on base only (τ −0.43), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ FCP in "app" fell with run order on base only (τ −0.38), not on PR: likely base's own behaviour, such as something that grows with each run.

<details><summary>21 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | CLS | ±0.000 (−0.001 … +0.006) | 0.020 |
| ✅ | home | FCP | −6% (−13 ms) (−10% … −2%) | 10.0% |
| ✅ | home | TTFB | +2% (±0 ms) (−4% … +10%) | 12.3% |
| ✅ | home | Main-thread CPU | −1% (−2 ms) (−2% … +1%) | 5.0% |
| ✅ | home | Server CPU | −3% (−9 ms) (−11% … +7%) | 15.6% |
| ✅ | home | Requests in all | 56, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 11, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | app | LCP | −2% (−19 ms) (−6% … +2%) | 6.3% |
| ✅ | app | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | app | FCP | +1% (+2 ms) (−3% … +4%) | 10.0% |
| ✅ | app | TTFB | ±0% (±0 ms) (−6% … +7%) | 10.6% |
| ✅ | app | Main-thread CPU | ±0% (−1 ms) (−1% … +1%) | 5.0% |
| ✅ | app | Requests in all | 165–166 → 165–166, varies between runs | any change in every run |
| ✅ | app | Queries in all | 39–42 → 39–42, varies between runs | +5 queries or +20% in a step, in every run |
| ✅ | users | CLS | +0.001 (±0.000 … +0.017) | 0.020 |
| ✅ | users | FCP | +3% (+4 ms) (±0% … +7%) | 10.0% |
| ✅ | users | Main-thread CPU | ±0% (+1 ms) (−1% … +2%) | 5.0% |
| ✅ | users | Server CPU | +7% (+13 ms) (−1% … +15%) | 15.3% |
| ✅ | users | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | users | Queries in all | 3, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | home | Memory growth | ±0.0 MB/loop (±0.0 … ±0.0); base ±0.0 MB/loop, PR ±0.0 MB/loop | 0.5 MB/loop |
</details>

<details><summary>How this was measured</summary>

40 pairs (checked at 20, 30 and 40: still unclear at 20 and 30), alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 7763 64-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 161.0.8219.4.
Base: `c5c8a76e046d9ba564425930f708aca8d0860242` at merge base `c5c8a76`; PR: `c5c8a76e046d9ba564425930f708aca8d0860242` at `c5c8a76`. Started with plain commands; the side not being measured was paused.
Server spans: h2database queries from OpenTelemetry (the app's own OpenTelemetry).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Memory: "home" looped 6 times in one page (back to its start page through the app's own links), 5 runs per side; after each loop, garbage collection, then the JS heap. Growth per loop is the slope over loops 2–6; it warns when the PR grows more than base, significantly and by at least 0.5 MB per loop, and never blocks.
The diagnostic runs also recorded CPU profiles (a sample every 250 µs, browser and Node server). A function counts as slower when both PR runs spent more time in it than both base runs, by at least 5 ms and 20%; it explains a CPU result but never decides one. Those runs record coverage too, which keeps V8 from optimizing, so a function's times there are larger than in the timed runs: compare base's with the PR's.
Database queries are counted per flow step from the server spans above (and from Postgres's statement log for a Postgres database); a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
A query is slower when its time per execution is at least 50% longer over the pairs (the interval's lower end) and costs at least 2 ms more per run; that warns, and blocks when Postgres's plan for it has a new full scan.
Took 11 min 16 s · raw samples: `result.json in the pairrun-results artifact`
</details>
