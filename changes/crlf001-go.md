- **CRLF001 ported to Go (fixes #159)** — flags `Header().Set`/`Add`
  with a tainted value on the response writer; request-header writes
  (`r.Header.Set`) and literal values stay silent. Fixtures in
  `v2_vuln.go`/`v2_clean.go` plus selftest EXPECTED/PINNED_MATRIX
  coverage.
