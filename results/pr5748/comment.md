<!-- pairrun -->
## pairrun · ❔ 1 inconclusive · ✅ 24 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | home | CLS | 0.072 | 0.072 | +0.002 (−0.001 … +0.033) | Inconclusive |

ℹ️ Stopped at 20 pairs: home · CLS was too noisy today to reach a verdict, even with 40 pairs.

<details><summary>24 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | −1% (−3 ms) (−6% … +3%) | 6.8% |
| ✅ | home | FCP | +1% (+1 ms) (−6% … +7%) | 10.0% |
| ✅ | home | TTFB | −7% (−1 ms) (−12% … −1%) | 10.0% |
| ✅ | home | Main-thread CPU | −1% (−1 ms) (−2% … +1%) | 5.0% |
| ✅ | home | Server CPU | +3% (+10 ms) (−5% … +12%) | 11.6% |
| ✅ | home | Requests in all | 56, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 11, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | app | LCP | −3% (−26 ms) (−7% … +2%) | 5.9% |
| ✅ | app | CLS | ±0.000 (−0.003 … +0.001) | 0.020 |
| ✅ | app | FCP | −3% (−12 ms) (−6% … +1%) | 10.0% |
| ✅ | app | TTFB | −14% (−1 ms) (−20% … −5%) | 15.0% |
| ✅ | app | Main-thread CPU | ±0% (−2 ms) (−2% … +2%) | 5.0% |
| ✅ | app | Server CPU | +2% (+16 ms) (−6% … +10%) | 11.3% |
| ✅ | app | Requests in all | 165–166 → 165–166, varies between runs | any change in every run |
| ✅ | app | Queries in all | 38–41 → 38–41, varies between runs | +5 queries or +20% in a step, in every run |
| ✅ | users | LCP | ±0% (±0 ms) (−3% … +3%) | 5.1% |
| ✅ | users | CLS | ±0.000 (−0.003 … +0.017) | 0.020 |
| ✅ | users | FCP | ±0% (±0 ms) (−3% … +3%) | 10.0% |
| ✅ | users | TTFB | +1% (±0 ms) (−9% … +9%) | 12.8% |
| ✅ | users | Main-thread CPU | −2% (−4 ms) (−5% … +1%) | 5.0% |
| ✅ | users | Server CPU | −2% (−5 ms) (−22% … +20%) | 36.8% |
| ✅ | users | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | users | Queries in all | 3, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | home | Memory growth | ±0.0 MB/loop (±0.0 … ±0.0); base ±0.0 MB/loop, PR ±0.0 MB/loop | 0.5 MB/loop |
</details>

<details><summary>How this was measured</summary>

20 pairs (checked at 20: too noisy today, more pairs wouldn't decide), alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, INTEL(R) XEON(R) PLATINUM 8573C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 161.0.8219.4.
All flows ran: there's no flow coverage for this merge base yet (the warm workflow on the default branch records it).
Base: `258326cb0494b831319e8bc63623611b0008aa23` at merge base `258326c`; PR: `ff90de15e30b734a9e21ce35ca6f86c708fc4493` at `ff90de1`. Started with plain commands; the side not being measured was paused.
Server spans: h2database queries from OpenTelemetry (the app's own OpenTelemetry).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Memory: "home" looped 6 times in one page (back to its start page through the app's own links), 5 runs per side; after each loop, garbage collection, then the JS heap. Growth per loop is the slope over loops 2–6; it warns when the PR grows more than base, significantly and by at least 0.5 MB per loop, and never blocks.
The diagnostic runs also recorded CPU profiles (a sample every 250 µs, browser and Node server). A function counts as slower when both PR runs spent more time in it than both base runs, by at least 5 ms and 20%; it explains a CPU result but never decides one. Those runs record coverage too, which keeps V8 from optimizing, so a function's times there are larger than in the timed runs: compare base's with the PR's.
Database queries are counted per flow step from the server spans above (and from Postgres's statement log for a Postgres database); a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
A query is slower when its time per execution is at least 50% longer over the pairs (the interval's lower end) and costs at least 2 ms more per run; that warns, and blocks when Postgres's plan for it has a new full scan.
Took 7 min 33 s · raw samples: `result.json in the pairrun-results artifact`
</details>
