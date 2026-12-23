<!-- pairrun -->
## pairrun · ⚠️ 1 warning · ❔ 2 inconclusive · ✅ 23 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ⚠️ | users · open | Database | 3× · 20 ms | 44× · 29 ms | +41 queries | More queries |
| ❔ | users | Main-thread CPU | 159 ms | 165 ms | +3% (+5 ms) (+1% … +9%) | Inconclusive |
| ❔ | users | Server CPU | 180 ms | 230 ms | +11% (+20 ms) (−6% … +46%) | Inconclusive |

📍 **users · open** · More queries → `apollo-portal/src/main/java/com/ctrip/framework/apollo/portal/spi/springsecurity/SpringSecurityUserService.java:107` *(called from your diff)*

🐢 **users** · slower on the server: `GET /openapi/v1/users` (`UserController.searchUsers`, `apollo-portal/src/main/java/com/ctrip/framework/apollo/openapi/v1/controller/UserController.java:73`) 4 ms → 12 ms

<details><summary>23 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | +1% (+3 ms) (−7% … +9%) | 10.6% |
| ✅ | home | CLS | ±0.000 (−0.007 … +0.012) | 0.021 |
| ✅ | home | FCP | −2% (−3 ms) (−9% … +6%) | 10.3% |
| ✅ | home | TTFB | ±0% (±0 ms) (−14% … +8%) | 19.0% |
| ✅ | home | Main-thread CPU | −1% (−1 ms) (−3% … +2%) | 5.0% |
| ✅ | home | Server CPU | −4% (−11 ms) (−19% … +17%) | 30.5% |
| ✅ | home | Requests in all | 56, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 11, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | app | LCP | −5% (−40 ms) (−9% … ±0%) | 8.4% |
| ✅ | app | CLS | ±0.000 (−0.001 … ±0.000) | 0.020 |
| ✅ | app | FCP | +4% (+11 ms) (−2% … +9%) | 10.0% |
| ✅ | app | TTFB | −3% (±0 ms) (−11% … +8%) | 16.6% |
| ✅ | app | Main-thread CPU | −1% (−6 ms) (−3% … ±0%) | 5.0% |
| ✅ | app | Server CPU | −3% (−24 ms) (−11% … +5%) | 12.1% |
| ✅ | app | Requests in all | 165, unchanged (every run) | any change in every run |
| ✅ | app | Queries in all | 39, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | users | LCP | +4% (+4 ms) (−7% … +13%) | 13.9% |
| ✅ | users | CLS | ±0.000 (−0.010 … +0.006) | 0.020 |
| ✅ | users | FCP | +4% (+4 ms) (−7% … +13%) | 13.9% |
| ✅ | users | TTFB | −6% (±0 ms) (−17% … +1%) | 14.0% |
| ✅ | users | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | users | Queries in all | 3 → 44 (see the table above) | +5 queries or +20% in a step, in every run |
| ✅ | home | Memory growth | ±0.0 MB/loop (±0.0 … ±0.0); base ±0.0 MB/loop, PR ±0.0 MB/loop | 0.5 MB/loop |
</details>

<details><summary>How this was measured</summary>

20 pairs (checked at 20: every blocking metric decided), alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V74 80-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 161.0.8219.4.
All flows ran: there's no flow coverage for this merge base yet (the warm workflow on the default branch records it).
Base: `c5c8a76e046d9ba564425930f708aca8d0860242` at merge base `c5c8a76`; PR: `04d430d27cff811bc67bdf069b7553546c0b2b27` at `04d430d`. Started with plain commands; the side not being measured was paused.
Server spans: h2database queries from OpenTelemetry (the app's own OpenTelemetry).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Memory: "home" looped 6 times in one page (back to its start page through the app's own links), 5 runs per side; after each loop, garbage collection, then the JS heap. Growth per loop is the slope over loops 2–6; it warns when the PR grows more than base, significantly and by at least 0.5 MB per loop, and never blocks.
The diagnostic runs also recorded CPU profiles (a sample every 250 µs, browser and Node server). A function counts as slower when both PR runs spent more time in it than both base runs, by at least 5 ms and 20%; it explains a CPU result but never decides one. Those runs record coverage too, which keeps V8 from optimizing, so a function's times there are larger than in the timed runs: compare base's with the PR's.
Database queries are counted per flow step from the server spans above (and from Postgres's statement log for a Postgres database); a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
A query is slower when its time per execution is at least 50% longer over the pairs (the interval's lower end) and costs at least 2 ms more per run; that warns, and blocks when Postgres's plan for it has a new full scan.
Took 6 min 58 s · raw samples: `result.json in the pairrun-results artifact`
</details>
