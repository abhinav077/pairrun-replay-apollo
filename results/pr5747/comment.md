<!-- pairrun -->
## pairrun · ✅ 25 passed

ℹ️ LCP in "home" fell with run order on base only (τ −0.49), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ FCP in "home" fell with run order on PR only (τ −0.45), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ LCP in "app" fell with run order on PR only (τ −0.48), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ Environment drift: FCP in "app" fell with run order on both sides (τ −0.46 base, −0.45 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

ℹ️ LCP in "users" fell with run order on PR only (τ −0.44), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ FCP in "users" fell with run order on PR only (τ −0.44), not on base: likely PR's own behaviour, such as something that grows with each run.

<details><summary>25 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | −2% (−5 ms) (−7% … +4%) | 8.2% |
| ✅ | home | CLS | −0.006 (−0.009 … ±0.000) | 0.020 |
| ✅ | home | FCP | −8% (−16 ms) (−12% … −3%) | 10.0% |
| ✅ | home | TTFB | ±0% (±0 ms) (−7% … +8%) | 12.5% |
| ✅ | home | Main-thread CPU | −2% (−4 ms) (−4% … −1%) | 5.0% |
| ✅ | home | Server CPU | −1% (−2 ms) (−14% … +14%) | 24.1% |
| ✅ | home | Requests in all | 56, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 11, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | app | LCP | ±0% (+3 ms) (−5% … +4%) | 7.1% |
| ✅ | app | CLS | ±0.000 (±0.000 … +0.001) | 0.020 |
| ✅ | app | FCP | +1% (+4 ms) (−2% … +5%) | 10.0% |
| ✅ | app | TTFB | +2% (±0 ms) (−7% … +11%) | 12.7% |
| ✅ | app | Main-thread CPU | ±0% (±0 ms) (−2% … +2%) | 5.0% |
| ✅ | app | Server CPU | +3% (+29 ms) (−3% … +10%) | 11.2% |
| ✅ | app | Requests in all | 165–166 → 165–166, varies between runs | any change in every run |
| ✅ | app | Queries in all | 38–41 → 38–41, varies between runs | +5 queries or +20% in a step, in every run |
| ✅ | users | LCP | ±0% (±0 ms) (−4% … +4%) | 5.6% |
| ✅ | users | CLS | +0.001 (±0.000 … +0.016) | 0.020 |
| ✅ | users | FCP | ±0% (±0 ms) (−4% … +4%) | 10.0% |
| ✅ | users | TTFB | +2% (±0 ms) (−8% … +13%) | 21.6% |
| ✅ | users | Main-thread CPU | ±0% (±0 ms) (−2% … +1%) | 5.0% |
| ✅ | users | Server CPU | ±0% (±0 ms) (−11% … +13%) | 17.9% |
| ✅ | users | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | users | Queries in all | 3, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | home | Memory growth | ±0.0 MB/loop (±0.0 … ±0.0); base ±0.0 MB/loop, PR ±0.0 MB/loop | 0.5 MB/loop |
</details>

<details><summary>How this was measured</summary>

30 pairs (checked at 20 and 30: every blocking metric decided), alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, INTEL(R) XEON(R) PLATINUM 8573C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 161.0.8219.4.
All flows ran: there's no flow coverage for this merge base yet (the warm workflow on the default branch records it).
Base: `ee940d2e9a94576c17b82ab78bb82af0869099a3` at merge base `ee940d2`; PR: `564379ec966a2373e310b52efc31df584aa69332` at `564379e`. Started with plain commands; the side not being measured was paused.
Server spans: h2database queries from OpenTelemetry (the app's own OpenTelemetry).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Memory: "home" looped 6 times in one page (back to its start page through the app's own links), 5 runs per side; after each loop, garbage collection, then the JS heap. Growth per loop is the slope over loops 2–6; it warns when the PR grows more than base, significantly and by at least 0.5 MB per loop, and never blocks.
The diagnostic runs also recorded CPU profiles (a sample every 250 µs, browser and Node server). A function counts as slower when both PR runs spent more time in it than both base runs, by at least 5 ms and 20%; it explains a CPU result but never decides one. Those runs record coverage too, which keeps V8 from optimizing, so a function's times there are larger than in the timed runs: compare base's with the PR's.
Database queries are counted per flow step from the server spans above (and from Postgres's statement log for a Postgres database); a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
A query is slower when its time per execution is at least 50% longer over the pairs (the interval's lower end) and costs at least 2 ms more per run; that warns, and blocks when Postgres's plan for it has a new full scan.
Took 9 min 21 s · raw samples: `result.json in the pairrun-results artifact`
</details>
