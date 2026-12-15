- **HDR002 ported to Rust (fixes #856)** — a served axum/actix app
  setting `Strict-Transport-Security` with a max-age below one year
  (or none), a `Content-Security-Policy` with `'unsafe-inline'` /
  `'unsafe-eval'`, or `X-Frame-Options` other than DENY/SAMEORIGIN
  via `insert_header` / `append_header` / `HeaderMap::insert` now
  fires HDR002 (medium, CWE-693); strong values stay silent. Rust
  fixtures extended (`rs_hdr002_vuln.rs`) and covered by selftest;
  `scan --rules` lists HDR002 with `js,py,go,php,rb,cs,rs`.
