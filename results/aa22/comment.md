<!-- pairrun -->
## pairrun · ❔ 1 inconclusive · ✅ 24 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | home | LCP | 184 ms | 192 ms | +3% (+6 ms) (−1% … +7%) | Inconclusive |

ℹ️ Environment drift: LCP in "home" fell with run order on both sides (τ −0.36 base, −0.50 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

ℹ️ FCP in "home" fell with run order on PR only (τ −0.37), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ TTFB in "home" fell with run order on base only (τ −0.46), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ LCP in "app" fell with run order on base only (τ −0.40), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ Environment drift: FCP in "app" fell with run order on both sides (τ −0.45 base, −0.35 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

ℹ️ Environment drift: LCP in "users" fell with run order on both sides (τ −0.43 base, −0.38 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

ℹ️ Environment drift: FCP in "users" fell with run order on both sides (τ −0.43 base, −0.38 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

<details><summary>24 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | CLS | ±0.000 (±0.000 … +0.007) | 0.020 |
| ✅ | home | FCP | +2% (+4 ms) (−1% … +6%) | 10.0% |
| ✅ | home | TTFB | +3% (±0 ms) (−3% … +10%) | 12.1% |
| ✅ | home | Main-thread CPU | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | home | Server CPU | −3% (−7 ms) (−13% … +10%) | 18.6% |
| ✅ | home | Requests in all | 56, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 11, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | app | LCP | ±0% (−2 ms) (−5% … +4%) | 8.2% |
| ✅ | app | CLS | ±0.000 (±0.000 … +0.001) | 0.020 |
| ✅ | app | FCP | −1% (−4 ms) (−6% … +4%) | 10.0% |
| ✅ | app | TTFB | +3% (±0 ms) (−4% … +12%) | 13.3% |
| ✅ | app | Main-thread CPU | ±0% (±0 ms) (−2% … +1%) | 5.0% |
| ✅ | app | Server CPU | +4% (+24 ms) (−6% … +11%) | 12.6% |
| ✅ | app | Requests in all | 165–166 → 165–166, varies between runs | any change in every run |
| ✅ | app | Queries in all | 39–42 → 39–42, varies between runs | +5 queries or +20% in a step, in every run |
| ✅ | users | LCP | −3% (−2 ms) (−8% … +2%) | 7.4% |
| ✅ | users | CLS | ±0.000 (−0.003 … +0.003) | 0.020 |
| ✅ | users | FCP | −3% (−2 ms) (−8% … +2%) | 10.0% |
| ✅ | users | TTFB | −3% (±0 ms) (−8% … +2%) | 10.0% |
| ✅ | users | Main-thread CPU | −1% (−1 ms) (−3% … +1%) | 5.0% |
| ✅ | users | Server CPU | −5% (−8 ms) (−14% … +4%) | 15.8% |
| ✅ | users | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | users | Queries in all | 3, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | home | Memory growth | ±0.0 MB/loop (±0.0 … ±0.0); base ±0.0 MB/loop, PR ±0.0 MB/loop | 0.5 MB/loop |
</details>

<details><summary>How this was measured</summary>

40 pairs (checked at 20, 30 and 40: still unclear at 20 and 30), alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V74 80-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 161.0.8219.4.
Base: `c5c8a76e046d9ba564425930f708aca8d0860242` at merge base `c5c8a76`; PR: `c5c8a76e046d9ba564425930f708aca8d0860242` at `c5c8a76`. Started with plain commands; the side not being measured was paused.
Server spans: h2database queries from OpenTelemetry (the app's own OpenTelemetry).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Memory: "home" looped 6 times in one page (back to its start page through the app's own links), 5 runs per side; after each loop, garbage collection, then the JS heap. Growth per loop is the slope over loops 2–6; it warns when the PR grows more than base, significantly and by at least 0.5 MB per loop, and never blocks.
The diagnostic runs also recorded CPU profiles (a sample every 250 µs, browser and Node server). A function counts as slower when both PR runs spent more time in it than both base runs, by at least 5 ms and 20%; it explains a CPU result but never decides one. Those runs record coverage too, which keeps V8 from optimizing, so a function's times there are larger than in the timed runs: compare base's with the PR's.
Database queries are counted per flow step from the server spans above (and from Postgres's statement log for a Postgres database); a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
A query is slower when its time per execution is at least 50% longer over the pairs (the interval's lower end) and costs at least 2 ms more per run; that warns, and blocks when Postgres's plan for it has a new full scan.
Took 10 min 16 s · raw samples: `result.json in the pairrun-results artifact`
</details>
