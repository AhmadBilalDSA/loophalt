- **TIMEOUT001 ported to Go (fixes #303)** — `http.Get` / `http.Post` /
  `http.NewRequest` / `client.Do` now fire TIMEOUT001 (medium, CWE-400)
  when the file has no `http.Client{Timeout: ...}` and no
  `context.WithTimeout`, and a bare `&http.Client{}` literal with no
  `Timeout` field fires on its own line (multi-line literals are balanced
  before judging; a zero `Timeout: 0` does not count). A client built with
  an explicit `Timeout`, or a `context.WithTimeout`, stays silent. Go
  fixtures extended and covered by selftest; `scan --rules` lists
  TIMEOUT001 with `py,rb,js,rs,cs,go`.
