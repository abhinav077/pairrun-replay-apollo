<!-- pairrun -->
## pairrun · ❔ 2 inconclusive · ✅ 23 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | app | TTFB | 6 ms | 6 ms | +10% (+1 ms) (+2% … +16%) | Inconclusive |
| ❔ | users | Server CPU | 220 ms | 220 ms | +9% (+20 ms) (−6% … +17%) | Inconclusive |

🐢 **app** · slower on the server: `GET /openapi/v1/apps/{appId}/envs/{env}/clusters/{clusterName}/missing-namespaces` (`NamespaceController.findMissingNamespaces`, `apollo-portal/src/main/java/com/ctrip/framework/apollo/openapi/v1/controller/NamespaceController.java:239`) 10 ms → 32 ms

🐢 **app** · slower on the server: `GET /apps/{appId}/appnamespaces` (`AppNamespaceController.getAppNamespaces`, `apollo-adminservice/src/main/java/com/ctrip/framework/apollo/adminservice/controller/AppNamespaceController.java:124`) 1 ms → 7 ms

ℹ️ LCP in "app" fell with run order on PR only (τ −0.51), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ FCP in "app" fell with run order on base only (τ −0.65), not on PR: likely base's own behaviour, such as something that grows with each run.

<details><summary>23 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | −1% (−3 ms) (−6% … +4%) | 7.3% |
| ✅ | home | CLS | ±0.000 (−0.006 … +0.004) | 0.020 |
| ✅ | home | FCP | −6% (−13 ms) (−13% … +1%) | 10.0% |
| ✅ | home | TTFB | −4% (±0 ms) (−14% … +5%) | 16.8% |
| ✅ | home | Main-thread CPU | ±0% (+1 ms) (−1% … +2%) | 5.0% |
| ✅ | home | Server CPU | −3% (−10 ms) (−16% … +12%) | 25.1% |
| ✅ | home | Requests in all | 56, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 11, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | app | LCP | +1% (+5 ms) (−3% … +4%) | 5.8% |
| ✅ | app | CLS | ±0.000 (±0.000 … +0.001) | 0.020 |
| ✅ | app | FCP | ±0% (−1 ms) (−5% … +4%) | 10.0% |
| ✅ | app | Main-thread CPU | −1% (−7 ms) (−3% … ±0%) | 5.0% |
| ✅ | app | Server CPU | −5% (−40 ms) (−11% … +4%) | 13.0% |
| ✅ | app | Requests in all | 165–166 → 165–166, varies between runs | any change in every run |
| ✅ | app | Queries in all | 38–41 → 38–41, varies between runs | +5 queries or +20% in a step, in every run |
| ✅ | users | LCP | −2% (−2 ms) (−3% … ±0%) | 5.0% |
| ✅ | users | CLS | −0.017 (−0.027 … ±0.000) | 0.020 |
| ✅ | users | FCP | −2% (−2 ms) (−3% … ±0%) | 10.0% |
| ✅ | users | TTFB | −3% (±0 ms) (−14% … +13%) | 19.8% |
| ✅ | users | Main-thread CPU | +1% (+1 ms) (−1% … +2%) | 5.0% |
| ✅ | users | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | users | Queries in all | 3, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | home | Memory growth | ±0.0 MB/loop (±0.0 … ±0.0); base ±0.0 MB/loop, PR ±0.0 MB/loop | 0.5 MB/loop |
</details>

<details><summary>How this was measured</summary>

20 pairs (checked at 20: every blocking metric decided), alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, INTEL(R) XEON(R) PLATINUM 8573C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 161.0.8219.4.
All flows ran: there's no flow coverage for this merge base yet (the warm workflow on the default branch records it).
Base: `0e479d5bdf8d4a5045754782a05b890d5c973ebd` at merge base `0e479d5`; PR: `a4fc71003b590cf93e39706e53c5a817b9e9ac89` at `a4fc710`. Started with plain commands; the side not being measured was paused.
Server spans: h2database queries from OpenTelemetry (the app's own OpenTelemetry).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Memory: "home" looped 6 times in one page (back to its start page through the app's own links), 5 runs per side; after each loop, garbage collection, then the JS heap. Growth per loop is the slope over loops 2–6; it warns when the PR grows more than base, significantly and by at least 0.5 MB per loop, and never blocks.
The diagnostic runs also recorded CPU profiles (a sample every 250 µs, browser and Node server). A function counts as slower when both PR runs spent more time in it than both base runs, by at least 5 ms and 20%; it explains a CPU result but never decides one. Those runs record coverage too, which keeps V8 from optimizing, so a function's times there are larger than in the timed runs: compare base's with the PR's.
Database queries are counted per flow step from the server spans above (and from Postgres's statement log for a Postgres database); a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
A query is slower when its time per execution is at least 50% longer over the pairs (the interval's lower end) and costs at least 2 ms more per run; that warns, and blocks when Postgres's plan for it has a new full scan.
Took 7 min 37 s · raw samples: `result.json in the pairrun-results artifact`
</details>
