<!-- pairrun -->
## pairrun · ⛔ the PR's app failed to seed its database

**The PR's app failed to seed its database**, so nothing was measured. Base (`dc06f4bcaac987230c8fb43d37a13910e6a922dd`) did fine, so it's the PR.

> "bash perf/seed.sh" failed: it exited with code 22

The app's last log lines are in the run log. They never go into comments: they can hold secrets.

<details><summary>How this was measured</summary>

Base: `dc06f4bcaac987230c8fb43d37a13910e6a922dd` at merge base `dc06f4b`; PR: `30ed43957396d4b576d3ed67bf918aa9e87ccf11` at `30ed439`. Started with plain commands; the side not being measured was paused.
Took 2 min 12 s · raw samples: `result.json in the pairrun-results artifact`
</details>
