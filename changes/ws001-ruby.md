- **WS001 ported to Ruby (fixes #1185)** — Rails ActionCable
  `config.action_cable.disable_request_forgery_protection = true`
  now fires WS001 (high, CWE-346): it turns off the WebSocket origin
  check, enabling cross-site WebSocket hijacking against logged-in
  users. `false`, an `allowed_request_origins` allowlist, and
  commented-out lines stay silent. Ruby fixtures extended and
  covered by selftest; `scan --rules` lists WS001 with `go,rb`.
