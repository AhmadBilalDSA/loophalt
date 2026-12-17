- **SES001 ported to C# (fixes #1136)** — an ASP.NET Core login
  action that writes a session identity key
  (`Session.SetString("user_id", ...)`,
  `Session.SetInt32("UserId", ...)`, `Session["userId"] = ...`)
  with no `Session.Clear()` earlier in the same action now fires
  SES001 (medium, CWE-384): the pre-login session ID an attacker
  may have fixated survives into the authenticated session.
  `Session.Clear()` before the write stays silent, as do clearing
  the key on logout (`Session["user_id"] = null`), non-identity
  keys (`"cart"`), a write with no login evidence in the action,
  and sinks named only in a comment or a string; a `Clear()` only
  after the write, or only in a different action, still fires.
  C# fixtures extended and covered by selftest; `scan --rules`
  lists SES001 with `php,py,rb,cs`.
