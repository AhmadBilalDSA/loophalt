- **LOG002 ported to Rust (fixes #704)** — user input interpolated
  into a `log::` / `tracing::` level-macro message now fires LOG002
  (medium, CWE-117) with a taint note:
  `log::info!("User login: {}", username)`,
  `tracing::info!("search: {}", query)`, captured (`{username}`) and
  named (`{user}`, `user = username`) placeholders, `format!` /
  concatenation builds, and messages built before the call
  (`let msg = format!("login {}", username); tracing::error!("{}", msg)`).
  Structured fields stay silent — `tracing::info!(username = %username,
  "login")`, the `%username` / `?username` / bare-name shorthand, and
  log-crate key-values (`log::info!(user = username; "login")`) — as do
  constant-only messages, a value sanitised inline or on a nearby line
  (`.replace('\n', " ")`, `.escape_debug()`, allowlist validation), and
  Debug placeholders (`{:?}`), which escape newlines. Rust fixtures
  extended and covered by selftest; the skill REFERENCE.md language
  list updated to match; `scan --rules` lists LOG002 with
  `js,py,go,php,rb,cs,rs`.
