- **REDOS003 — C# Regex matching with no matchTimeout (fixes #1079)** —
  `Regex.IsMatch` / `Match` / `Matches` / `Replace` / `Split` and
  `new Regex(...)` with no `TimeSpan` matchTimeout argument and no
  `RegexOptions.NonBacktracking` now fire REDOS003 (medium,
  CWE-1333): without a timeout, even a merely slow pattern against
  attacker-controlled input can pin a thread in backtracking. The
  same calls with a timeout (positional or named `matchTimeout:`)
  or NonBacktracking stay silent, as do a commented-out call and
  the sink named only in a string; a call REDOS001 (nested-
  quantifier literal) or REDOS002 (user-built `new Regex()`
  pattern) already reports is not double-reported. C# fixtures
  extended and covered by selftest; `scan --rules` lists REDOS003
  with `cs`.
