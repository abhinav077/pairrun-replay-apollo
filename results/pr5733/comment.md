<!-- pairrun -->
## pairrun · ❔ 1 inconclusive · ✅ 24 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | app | Server CPU | 580 ms | 665 ms | +9% (+52 ms) (−3% … +18%) | Inconclusive |

🐢 **app** · slower on the server: `GET /openapi/v1/apps/{appId}/envs/{env}/clusters/{clusterName}/missing-namespaces` (`NamespaceController.findMissingNamespaces`, `apollo-portal/src/main/java/com/ctrip/framework/apollo/openapi/v1/controller/NamespaceController.java:239`) 7 ms → 15 ms

ℹ️ Environment drift: LCP in "home" fell with run order on both sides (τ −0.58 base, −0.47 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

ℹ️ Environment drift: FCP in "home" fell with run order on both sides (τ −0.42 base, −0.45 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

ℹ️ Environment drift: TTFB in "home" fell with run order on both sides (τ −0.41 base, −0.48 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

ℹ️ LCP in "app" fell with run order on PR only (τ −0.42), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ LCP in "users" fell with run order on PR only (τ −0.40), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ FCP in "users" fell with run order on PR only (τ −0.40), not on base: likely PR's own behaviour, such as something that grows with each run.

<details><summary>24 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | +1% (+1 ms) (−3% … +4%) | 5.1% |
| ✅ | home | CLS | ±0.000 (−0.001 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (±0 ms) (−5% … +4%) | 10.0% |
| ✅ | home | TTFB | −6% (±0 ms) (−13% … ±0%) | 10.9% |
| ✅ | home | Main-thread CPU | ±0% (±0 ms) (−2% … +2%) | 5.0% |
| ✅ | home | Server CPU | −4% (−9 ms) (−14% … +12%) | 22.2% |
| ✅ | home | Requests in all | 56, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 11, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | app | LCP | −1% (−10 ms) (−13% … +8%) | 15.7% |
| ✅ | app | CLS | ±0.000 (−0.001 … +0.001) | 0.020 |
| ✅ | app | FCP | −4% (−10 ms) (−10% … +4%) | 10.9% |
| ✅ | app | TTFB | ±0% (±0 ms) (−9% … +8%) | 12.3% |
| ✅ | app | Main-thread CPU | +1% (+4 ms) (−2% … +3%) | 5.0% |
| ✅ | app | Requests in all | 165–166 → 165–166, varies between runs | any change in every run |
| ✅ | app | Queries in all | 38–41 → 38–41, varies between runs | +5 queries or +20% in a step, in every run |
| ✅ | users | LCP | +1% (+1 ms) (−4% … +7%) | 8.1% |
| ✅ | users | CLS | ±0.000 (−0.002 … +0.015) | 0.020 |
| ✅ | users | FCP | +1% (+1 ms) (−4% … +7%) | 10.0% |
| ✅ | users | TTFB | −1% (±0 ms) (−9% … +8%) | 18.8% |
| ✅ | users | Main-thread CPU | +1% (+1 ms) (−1% … +3%) | 5.0% |
| ✅ | users | Server CPU | −3% (−6 ms) (−14% … +8%) | 18.6% |
| ✅ | users | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | users | Queries in all | 3, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | home | Memory growth | ±0.0 MB/loop (±0.0 … ±0.0); base ±0.0 MB/loop, PR ±0.0 MB/loop | 0.5 MB/loop |
</details>

<details><summary>How this was measured</summary>

30 pairs (checked at 20 and 30: every blocking metric decided), alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6975P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 161.0.8219.4.
All flows ran: there's no flow coverage for this merge base yet (the warm workflow on the default branch records it).
Base: `e27fdd684aae8fe24ce8c15c9c0a8d021561f237` at merge base `e27fdd6`; PR: `22d57c651b3c3ab1b88efe4f7b0fffcea953ef20` at `22d57c6`. Started with plain commands; the side not being measured was paused.
Server spans: h2database queries from OpenTelemetry (the app's own OpenTelemetry).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Memory: "home" looped 6 times in one page (back to its start page through the app's own links), 5 runs per side; after each loop, garbage collection, then the JS heap. Growth per loop is the slope over loops 2–6; it warns when the PR grows more than base, significantly and by at least 0.5 MB per loop, and never blocks.
The diagnostic runs also recorded CPU profiles (a sample every 250 µs, browser and Node server). A function counts as slower when both PR runs spent more time in it than both base runs, by at least 5 ms and 20%; it explains a CPU result but never decides one. Those runs record coverage too, which keeps V8 from optimizing, so a function's times there are larger than in the timed runs: compare base's with the PR's.
Database queries are counted per flow step from the server spans above (and from Postgres's statement log for a Postgres database); a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
A query is slower when its time per execution is at least 50% longer over the pairs (the interval's lower end) and costs at least 2 ms more per run; that warns, and blocks when Postgres's plan for it has a new full scan.
Took 8 min 1 s · raw samples: `result.json in the pairrun-results artifact`
</details>
