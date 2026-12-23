<!-- pairrun -->
## pairrun · ❔ 2 inconclusive · ✅ 23 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | home | LCP | 164 ms | 170 ms | +3% (+4 ms) (±0% … +5%) | Inconclusive |
| ❔ | app | LCP | 686 ms | 696 ms | +4% (+26 ms) (−1% … +11%) | Inconclusive |

ℹ️ LCP in "home" fell with run order on PR only (τ −0.44), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ TTFB in "home" fell with run order on PR only (τ −0.33), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ LCP in "app" fell with run order on base only (τ −0.33), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ TTFB in "app" fell with run order on base only (τ −0.35), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ LCP in "users" fell with run order on base only (τ −0.36), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ FCP in "users" fell with run order on base only (τ −0.36), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ TTFB in "users" fell with run order on PR only (τ −0.43), not on base: likely PR's own behaviour, such as something that grows with each run.

<details><summary>23 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | CLS | ±0.000 (−0.001 … +0.010) | 0.020 |
| ✅ | home | FCP | +2% (+4 ms) (−2% … +6%) | 10.0% |
| ✅ | home | TTFB | +1% (±0 ms) (−4% … +9%) | 10.0% |
| ✅ | home | Main-thread CPU | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | home | Server CPU | +4% (+7 ms) (−6% … +15%) | 15.4% |
| ✅ | home | Requests in all | 56, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 11, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | app | CLS | ±0.000 (±0.000 … +0.001) | 0.020 |
| ✅ | app | FCP | ±0% (−1 ms) (−5% … +5%) | 10.0% |
| ✅ | app | TTFB | −6% (±0 ms) (−13% … +1%) | 13.6% |
| ✅ | app | Main-thread CPU | +2% (+8 ms) (±0% … +3%) | 5.0% |
| ✅ | app | Server CPU | −2% (−9 ms) (−9% … +6%) | 10.4% |
| ✅ | app | Requests in all | 165–166 → 165–166, varies between runs | any change in every run |
| ✅ | app | Queries in all | 39–42 → 39–42, varies between runs | +5 queries or +20% in a step, in every run |
| ✅ | users | LCP | ±0% (±0 ms) (−5% … +4%) | 6.4% |
| ✅ | users | CLS | −0.001 (−0.006 … +0.001) | 0.020 |
| ✅ | users | FCP | ±0% (±0 ms) (−5% … +4%) | 10.0% |
| ✅ | users | TTFB | −6% (±0 ms) (−12% … ±0%) | 10.4% |
| ✅ | users | Main-thread CPU | ±0% (±0 ms) (−2% … +1%) | 5.0% |
| ✅ | users | Server CPU | −6% (−9 ms) (−16% … +5%) | 18.1% |
| ✅ | users | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | users | Queries in all | 3, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | home | Memory growth | ±0.0 MB/loop (±0.0 … ±0.0); base ±0.0 MB/loop, PR ±0.0 MB/loop | 0.5 MB/loop |
</details>

<details><summary>How this was measured</summary>

40 pairs (checked at 20, 30 and 40: still unclear at 20 and 30), alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6975P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 161.0.8219.4.
Base: `c5c8a76e046d9ba564425930f708aca8d0860242` at merge base `c5c8a76`; PR: `c5c8a76e046d9ba564425930f708aca8d0860242` at `c5c8a76`. Started with plain commands; the side not being measured was paused.
Server spans: h2database queries from OpenTelemetry (the app's own OpenTelemetry).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Memory: "home" looped 6 times in one page (back to its start page through the app's own links), 5 runs per side; after each loop, garbage collection, then the JS heap. Growth per loop is the slope over loops 2–6; it warns when the PR grows more than base, significantly and by at least 0.5 MB per loop, and never blocks.
The diagnostic runs also recorded CPU profiles (a sample every 250 µs, browser and Node server). A function counts as slower when both PR runs spent more time in it than both base runs, by at least 5 ms and 20%; it explains a CPU result but never decides one. Those runs record coverage too, which keeps V8 from optimizing, so a function's times there are larger than in the timed runs: compare base's with the PR's.
Database queries are counted per flow step from the server spans above (and from Postgres's statement log for a Postgres database); a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
A query is slower when its time per execution is at least 50% longer over the pairs (the interval's lower end) and costs at least 2 ms more per run; that warns, and blocks when Postgres's plan for it has a new full scan.
Took 9 min 38 s · raw samples: `result.json in the pairrun-results artifact`
</details>
