<!-- pairrun -->
## pairrun · ✅ 25 passed

ℹ️ LCP in "home" fell with run order on PR only (τ −0.50), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ Environment drift: TTFB in "home" fell with run order on both sides (τ −0.49 base, −0.46 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

ℹ️ Environment drift: LCP in "app" fell with run order on both sides (τ −0.44 base, −0.39 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

ℹ️ LCP in "users" fell with run order on base only (τ −0.49), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ FCP in "users" fell with run order on base only (τ −0.49), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ Environment drift: TTFB in "users" fell with run order on both sides (τ −0.39 base, −0.41 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

<details><summary>25 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | +3% (+5 ms) (−4% … +10%) | 10.5% |
| ✅ | home | CLS | ±0.000 (−0.007 … +0.001) | 0.020 |
| ✅ | home | FCP | −4% (−6 ms) (−9% … +2%) | 10.0% |
| ✅ | home | TTFB | −1% (±0 ms) (−9% … +5%) | 10.5% |
| ✅ | home | Main-thread CPU | −2% (−2 ms) (−4% … +1%) | 8.6% |
| ✅ | home | Server CPU | −8% (−18 ms) (−17% … +8%) | 22.2% |
| ✅ | home | Requests in all | 56, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 11, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | app | LCP | −1% (−5 ms) (−9% … +10%) | 14.2% |
| ✅ | app | CLS | ±0.000 (−0.001 … +0.001) | 0.020 |
| ✅ | app | FCP | −1% (−3 ms) (−8% … +6%) | 10.4% |
| ✅ | app | TTFB | −1% (±0 ms) (−12% … +6%) | 15.6% |
| ✅ | app | Main-thread CPU | ±0% (−2 ms) (−2% … +1%) | 5.0% |
| ✅ | app | Server CPU | −4% (−25 ms) (−9% … +3%) | 11.7% |
| ✅ | app | Requests in all | 165–166 → 165–166, varies between runs | any change in every run |
| ✅ | app | Queries in all | 39–42 → 39–42, varies between runs | +5 queries or +20% in a step, in every run |
| ✅ | users | LCP | −5% (−4 ms) (−10% … ±0%) | 9.4% |
| ✅ | users | CLS | +0.001 (−0.001 … +0.017) | 0.020 |
| ✅ | users | FCP | −5% (−4 ms) (−10% … ±0%) | 10.0% |
| ✅ | users | TTFB | −7% (±0 ms) (−13% … −1%) | 10.1% |
| ✅ | users | Main-thread CPU | −1% (−1 ms) (−3% … +1%) | 5.0% |
| ✅ | users | Server CPU | −6% (−9 ms) (−14% … +4%) | 15.6% |
| ✅ | users | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | users | Queries in all | 3, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | home | Memory growth | ±0.0 MB/loop (±0.0 … ±0.0); base ±0.0 MB/loop, PR ±0.0 MB/loop | 0.5 MB/loop |
</details>

<details><summary>How this was measured</summary>

30 pairs (checked at 20 and 30: every blocking metric decided), alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V45 96-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 161.0.8219.4.
Base: `c5c8a76e046d9ba564425930f708aca8d0860242` at merge base `c5c8a76`; PR: `c5c8a76e046d9ba564425930f708aca8d0860242` at `c5c8a76`. Started with plain commands; the side not being measured was paused.
Server spans: h2database queries from OpenTelemetry (the app's own OpenTelemetry).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Memory: "home" looped 6 times in one page (back to its start page through the app's own links), 5 runs per side; after each loop, garbage collection, then the JS heap. Growth per loop is the slope over loops 2–6; it warns when the PR grows more than base, significantly and by at least 0.5 MB per loop, and never blocks.
The diagnostic runs also recorded CPU profiles (a sample every 250 µs, browser and Node server). A function counts as slower when both PR runs spent more time in it than both base runs, by at least 5 ms and 20%; it explains a CPU result but never decides one. Those runs record coverage too, which keeps V8 from optimizing, so a function's times there are larger than in the timed runs: compare base's with the PR's.
Database queries are counted per flow step from the server spans above (and from Postgres's statement log for a Postgres database); a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
A query is slower when its time per execution is at least 50% longer over the pairs (the interval's lower end) and costs at least 2 ms more per run; that warns, and blocks when Postgres's plan for it has a new full scan.
Took 8 min 18 s · raw samples: `result.json in the pairrun-results artifact`
</details>
