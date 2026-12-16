- **COOKIE001 ported to C# (fixes #465)** — ASP.NET Core
  `Response.Cookies.Append(name, value)` with no `CookieOptions`, or
  options missing `HttpOnly`/`Secure` (or either explicitly `false`),
  a `new Cookie`/`HttpCookie` without `HttpOnly = true` and
  `Secure = true`, and a hand-built
  `Response.Headers.Append("Set-Cookie", ...)` without `HttpOnly` /
  `Secure` now fire COOKIE001 (medium, CWE-1004 for HttpOnly,
  CWE-614 for Secure). Options with both flags true (including a
  multi-line `CookieOptions` initializer, an options variable built
  just above, and flag assignments on a bound cookie variable) and a
  `Set-Cookie` value carrying both flags stay silent. C# fixtures
  extended and covered by selftest; `scan --rules` lists COOKIE001
  with `js,py,php,rb,rs,go,cs`.
