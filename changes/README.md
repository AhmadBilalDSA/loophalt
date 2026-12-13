# Changelog fragments

Every PR adds **one file here** instead of editing `CHANGELOG.md`:
name it after the rule or PR (for example `changes/path003-rust.md`)
and start it with a single bullet:

```markdown
- **RULE001 ported to Rust (fixes #123)** — what now fires, what
  stays silent, and the fixture/selftest coverage added.
```

Two PRs adding two different files can never conflict, which is the
point: editing the shared `CHANGELOG.md` (and bumping the old manual
`CACHE_VERSION`) is what made every merge conflict with every other
open PR.

Do not edit `CHANGELOG.md`, do not bump any version number, and do
not update rule counts in the README — `CACHE_VERSION` is derived
from the scanner source automatically, and counts are regenerated
by the maintainer with `scripts/check_counts.py --write`. At release
time the maintainer collects these fragments into `CHANGELOG.md`
with `scripts/collect_changelog.py`.
