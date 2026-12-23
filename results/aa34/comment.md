<!-- pairrun -->
## pairrun · ❔ 2 inconclusive · ✅ 23 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | home | Server CPU | 235 ms | 260 ms | +8% (+19 ms) (−6% … +22%) | Inconclusive |
| ❔ | app | LCP | 576 ms | 700 ms | +2% (+10 ms) (−1% … +18%) | Inconclusive |

🐢 **home** · slower on the server: `GET /vendor/angular/angular.min.js` 17 ms → 24 ms

🐢 **home** · slower on the server: `GET /vendor/select2/select2.min.js` 8 ms → 13 ms

🐢 **app** · slower on the server: `GET /openapi/v1/apps/{appId}/envs/{env}/clusters/{clusterName}/missing-namespaces` (`NamespaceController.findMissingNamespaces`, `apollo-portal/src/main/java/com/ctrip/framework/apollo/openapi/v1/controller/NamespaceController.java:246`) 11 ms → 20 ms

ℹ️ CLS in "home" fell with run order on base only (τ −0.57), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ LCP in "app" fell with run order on base only (τ −0.58), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ Stopped at 20 pairs: app · LCP was too noisy today to reach a verdict, even with 40 pairs.

<details><summary>23 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (±0 ms) (−7% … +7%) | 10.0% |
| ✅ | home | CLS | −0.002 (−0.021 … +0.005) | 0.020 |
| ✅ | home | FCP | ±0% (±0 ms) (−5% … +5%) | 10.0% |
| ✅ | home | TTFB | −1% (±0 ms) (−9% … +6%) | 11.1% |
| ✅ | home | Main-thread CPU | +1% (+1 ms) (±0% … +2%) | 5.0% |
| ✅ | home | Requests in all | 56, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 11, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | app | CLS | ±0.000 (−0.001 … +0.001) | 0.020 |
| ✅ | app | FCP | −4% (−10 ms) (−11% … +4%) | 10.7% |
| ✅ | app | TTFB | −14% (−1 ms) (−19% … −2%) | 15.4% |
| ✅ | app | Main-thread CPU | +1% (+5 ms) (−1% … +3%) | 5.0% |
| ✅ | app | Server CPU | −2% (−18 ms) (−11% … +6%) | 15.1% |
| ✅ | app | Requests in all | 165–166 → 165–166, varies between runs | any change in every run |
| ✅ | app | Queries in all | 39–42 → 39–42, varies between runs | +5 queries or +20% in a step, in every run |
| ✅ | users | LCP | −2% (−2 ms) (−11% … +7%) | 14.0% |
| ✅ | users | CLS | ±0.000 (−0.005 … +0.003) | 0.020 |
| ✅ | users | FCP | −2% (−2 ms) (−11% … +7%) | 14.0% |
| ✅ | users | TTFB | −3% (±0 ms) (−10% … +8%) | 15.2% |
| ✅ | users | Main-thread CPU | −2% (−2 ms) (−3% … −1%) | 5.0% |
| ✅ | users | Server CPU | −13% (−23 ms) (−24% … ±0%) | 20.7% |
| ✅ | users | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | users | Queries in all | 3, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | home | Memory growth | ±0.0 MB/loop (±0.0 … ±0.0); base ±0.0 MB/loop, PR ±0.0 MB/loop | 0.5 MB/loop |
</details>

<details><summary>How this was measured</summary>

20 pairs (checked at 20: too noisy today, more pairs wouldn't decide), alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6975P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 161.0.8219.4.
Base: `c5c8a76e046d9ba564425930f708aca8d0860242` at merge base `c5c8a76`; PR: `c5c8a76e046d9ba564425930f708aca8d0860242` at `c5c8a76`. Started with plain commands; the side not being measured was paused.
Server spans: h2database queries from OpenTelemetry (the app's own OpenTelemetry).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Memory: "home" looped 6 times in one page (back to its start page through the app's own links), 5 runs per side; after each loop, garbage collection, then the JS heap. Growth per loop is the slope over loops 2–6; it warns when the PR grows more than base, significantly and by at least 0.5 MB per loop, and never blocks.
The diagnostic runs also recorded CPU profiles (a sample every 250 µs, browser and Node server). A function counts as slower when both PR runs spent more time in it than both base runs, by at least 5 ms and 20%; it explains a CPU result but never decides one. Those runs record coverage too, which keeps V8 from optimizing, so a function's times there are larger than in the timed runs: compare base's with the PR's.
Database queries are counted per flow step from the server spans above (and from Postgres's statement log for a Postgres database); a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
A query is slower when its time per execution is at least 50% longer over the pairs (the interval's lower end) and costs at least 2 ms more per run; that warns, and blocks when Postgres's plan for it has a new full scan.
Took 6 min 34 s · raw samples: `result.json in the pairrun-results artifact`
</details>
