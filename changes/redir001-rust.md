- **REDIR001 ported to Rust (fixes #774)** — axum `Redirect::to` /
  `Redirect::permanent` / `Redirect::temporary` and actix
  `HttpResponse::Found` with a user-controlled `Location` header now
  fire REDIR001 (medium, CWE-601) when the target comes from request
  input; constant targets stay silent. Rust fixtures extended and
  covered by selftest; `scan --rules` lists REDIR001 with
  `js,py,go,php,rb,cs,rs`.
