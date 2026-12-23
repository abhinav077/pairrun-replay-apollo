<!-- pairrun -->
## pairrun · ⛔ 1 regression · ⚠️ 1 warning · ❔ 1 inconclusive · ✅ 22 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ⛔ | app | LCP | 708 ms | 1,102 ms | +61% (+429 ms) (+47% … +72%) | Regression |
| ⚠️ | app | TTFB | 5 ms | 6 ms | +20% (+1 ms) (+8% … +29%) | Slower |
| ❔ | home | Server CPU | 220 ms | 255 ms | +16% (+36 ms) (−5% … +46%) | Inconclusive |

📍 **app** · LCP +61% (+429 ms) (+47% … +72%), TTFB → `apollo-portal/src/main/java/com/ctrip/framework/apollo/openapi/v1/controller/NamespaceController.java:171` *(in your diff)*

🖼️ **app:** LCP element `div#BODY81dpqq96csi > section > div.namespace-view-table > div.J_namespace-release-tip.well` (base: `div#BODYo285tefpna > section > div.namespace-view-table > div.J_namespace-release-tip.well`)

🐢 **app** · slower on the server: `GET /openapi/v1/envs/{env}/apps/{appId}/clusters/{clusterName}/namespaces` (`NamespaceController.findNamespaces`, `apollo-portal/src/main/java/com/ctrip/framework/apollo/openapi/v1/controller/NamespaceController.java:171`) 24 ms → 474 ms

🐢 **app** · slower on the server: `GET /vendor/ui-ace/ace.js` 27 ms → 33 ms

ℹ️ TTFB in "home" fell with run order on base only (τ −0.53), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ LCP in "app" fell with run order on base only (τ −0.51), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ FCP in "app" fell with run order on base only (τ −0.61), not on PR: likely base's own behaviour, such as something that grows with each run.

<details><summary>22 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (±0 ms) (−6% … +8%) | 10.2% |
| ✅ | home | CLS | −0.007 (−0.024 … ±0.000) | 0.020 |
| ✅ | home | FCP | −4% (−7 ms) (−11% … +5%) | 12.8% |
| ✅ | home | TTFB | −6% (±0 ms) (−12% … +2%) | 10.3% |
| ✅ | home | Main-thread CPU | ±0% (±0 ms) (−3% … +4%) | 6.1% |
| ✅ | home | Requests in all | 56, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 11, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | app | CLS | ±0.000 (±0.000 … +0.001) | 0.020 |
| ✅ | app | FCP | +1% (+2 ms) (−7% … +11%) | 13.0% |
| ✅ | app | Main-thread CPU | −2% (−6 ms) (−4% … +2%) | 5.6% |
| ✅ | app | Server CPU | +1% (+8 ms) (−7% … +14%) | 16.0% |
| ✅ | app | Requests in all | 165, unchanged (every run) | any change in every run |
| ✅ | app | Queries in all | 39, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | users | LCP | ±0% (±0 ms) (−6% … +10%) | 17.3% |
| ✅ | users | CLS | −0.001 (−0.014 … +0.006) | 0.020 |
| ✅ | users | FCP | ±0% (±0 ms) (−6% … +10%) | 17.3% |
| ✅ | users | TTFB | −4% (±0 ms) (−11% … +5%) | 19.6% |
| ✅ | users | Main-thread CPU | +1% (+1 ms) (−2% … +3%) | 5.0% |
| ✅ | users | Server CPU | +4% (+7 ms) (−11% … +22%) | 36.4% |
| ✅ | users | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | users | Queries in all | 3, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | home | Memory growth | ±0.0 MB/loop (±0.0 … ±0.0); base ±0.0 MB/loop, PR ±0.0 MB/loop | 0.5 MB/loop |
</details>

<details><summary>Screenshots of the slower flows</summary>

In the results folder, next to result.json:

- app · open: base `diagnostics/app-base-130.step-1.png`, PR `diagnostics/app-pr-131.step-1.png`
</details>

<details><summary>How this was measured</summary>

20 pairs (checked at 20: every blocking metric decided), alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V45 96-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 161.0.8219.4.
All flows ran: there's no flow coverage for this merge base yet (the warm workflow on the default branch records it).
Base: `c5c8a76e046d9ba564425930f708aca8d0860242` at merge base `c5c8a76`; PR: `93291442ffe96bc54fa64b36b73ca87614a00fb4` at `9329144`. Started with plain commands; the side not being measured was paused.
Server spans: h2database queries from OpenTelemetry (the app's own OpenTelemetry).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Memory: "home" looped 6 times in one page (back to its start page through the app's own links), 5 runs per side; after each loop, garbage collection, then the JS heap. Growth per loop is the slope over loops 2–6; it warns when the PR grows more than base, significantly and by at least 0.5 MB per loop, and never blocks.
The diagnostic runs also recorded CPU profiles (a sample every 250 µs, browser and Node server). A function counts as slower when both PR runs spent more time in it than both base runs, by at least 5 ms and 20%; it explains a CPU result but never decides one. Those runs record coverage too, which keeps V8 from optimizing, so a function's times there are larger than in the timed runs: compare base's with the PR's.
Database queries are counted per flow step from the server spans above (and from Postgres's statement log for a Postgres database); a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
A query is slower when its time per execution is at least 50% longer over the pairs (the interval's lower end) and costs at least 2 ms more per run; that warns, and blocks when Postgres's plan for it has a new full scan.
Took 7 min 1 s · raw samples: `result.json in the pairrun-results artifact`
</details>
