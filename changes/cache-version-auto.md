- **CACHE_VERSION is now derived automatically** — the manual
  counter (last value 209) and its per-PR number claims are gone.
  The cache identity is a digest of the scanner source, so any rule
  change invalidates old caches with no bump to remember, and no PR
  touches a shared version line. Changelog entries move to
  per-PR fragments under `changes/` (collected into `CHANGELOG.md`
  at release time), and quoted rule counts are regenerated with
  `scripts/check_counts.py` instead of being edited by hand.
