<!-- pairrun -->
## pairrun · ⚠️ 1 warning · ❔ 3 inconclusive · ✅ 22 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ⚠️ | users · open | Database | 3× · 20 ms | 44× · 33 ms | +41 queries | More queries |
| ❔ | app | TTFB | 6 ms | 6 ms | +4% (±0 ms) (−3% … +12%) | Inconclusive |
| ❔ | users | Main-thread CPU | 197 ms | 205 ms | +5% (+10 ms) (+2% … +11%) | Inconclusive |
| ❔ | users | Server CPU | 235 ms | 265 ms | +13% (+30 ms) (−2% … +31%) | Inconclusive |

📍 **users · open** · More queries → `apollo-portal/src/main/java/com/ctrip/framework/apollo/portal/spi/springsecurity/SpringSecurityUserService.java:107` *(called from your diff)*

🐢 **users** · slower on the server: `GET /openapi/v1/users` (`UserController.searchUsers`, `apollo-portal/src/main/java/com/ctrip/framework/apollo/openapi/v1/controller/UserController.java:73`) 5 ms → 17 ms

🐢 **users** · slower on the server: `GET /vendor/angular/angular.min.js` 22 ms → 27 ms

ℹ️ FCP in "app" fell with run order on PR only (τ −0.61), not on base: likely PR's own behaviour, such as something that grows with each run.

<details><summary>22 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | +5% (+11 ms) (−5% … +12%) | 13.2% |
| ✅ | home | CLS | −0.006 (−0.033 … +0.001) | 0.020 |
| ✅ | home | FCP | +1% (+2 ms) (−6% … +9%) | 10.8% |
| ✅ | home | TTFB | +10% (+1 ms) (−5% … +23%) | 31.4% |
| ✅ | home | Main-thread CPU | +1% (+1 ms) (−3% … +3%) | 5.0% |
| ✅ | home | Server CPU | +7% (+21 ms) (−10% … +25%) | 32.0% |
| ✅ | home | Requests in all | 56, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 11, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | app | LCP | −2% (−16 ms) (−5% … +4%) | 7.6% |
| ✅ | app | CLS | +0.001 (±0.000 … +0.002) | 0.020 |
| ✅ | app | FCP | −3% (−10 ms) (−6% … ±0%) | 10.0% |
| ✅ | app | Main-thread CPU | ±0% (±0 ms) (−2% … +2%) | 5.0% |
| ✅ | app | Server CPU | −1% (−10 ms) (−11% … +8%) | 14.2% |
| ✅ | app | Requests in all | 165–166 → 165–166, varies between runs | any change in every run |
| ✅ | app | Queries in all | 39–42 → 39–42, varies between runs | +5 queries or +20% in a step, in every run |
| ✅ | users | LCP | −2% (−2 ms) (−5% … +4%) | 6.6% |
| ✅ | users | CLS | −0.001 (−0.004 … +0.002) | 0.020 |
| ✅ | users | FCP | −2% (−2 ms) (−5% … +4%) | 10.0% |
| ✅ | users | TTFB | −2% (±0 ms) (−15% … +12%) | 36.7% |
| ✅ | users | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | users | Queries in all | 3 → 44 (see the table above) | +5 queries or +20% in a step, in every run |
| ✅ | home | Memory growth | ±0.0 MB/loop (±0.0 … ±0.0); base ±0.0 MB/loop, PR ±0.0 MB/loop | 0.5 MB/loop |
</details>

<details><summary>How this was measured</summary>

20 pairs (checked at 20: every blocking metric decided), alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 7763 64-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 159.0.8154.6.
All flows ran: there's no flow coverage for this merge base yet (the warm workflow on the default branch records it).
Base: `806c8edf70fd8b8f8c468881aaa07694c12037a0` at merge base `806c8ed`; PR: `184b0cfcc3e8fdc46de7a410330b186df1031e6a` at `184b0cf`. Started with plain commands; the side not being measured was paused.
Server spans: H2 queries from OpenTelemetry (the app's own OpenTelemetry).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Memory: "home" looped 6 times in one page (back to its start page through the app's own links), 5 runs per side; after each loop, garbage collection, then the JS heap. Growth per loop is the slope over loops 2–6; it warns when the PR grows more than base, significantly and by at least 0.5 MB per loop, and never blocks.
The diagnostic runs also recorded CPU profiles (a sample every 250 µs, browser and Node server). A function counts as slower when both PR runs spent more time in it than both base runs, by at least 5 ms and 20%; it explains a CPU result but never decides one. Those runs record coverage too, which keeps V8 from optimizing, so a function's times there are larger than in the timed runs: compare base's with the PR's.
Database queries are counted per flow step from the server spans above (and from Postgres's statement log for a Postgres database); a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
A query is slower when its time per execution is at least 50% longer over the pairs (the interval's lower end) and costs at least 2 ms more per run; that warns, and blocks when Postgres's plan for it has a new full scan.
Took 7 min 40 s · raw samples: `result.json in the pairrun-results artifact`
</details>
