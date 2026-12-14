- **SES001 ported to Ruby (fixes #926)** — a Rails login action
  that assigns `session[:user_id]` (or a similar identity key such
  as `session[:current_user_id]`) with no `reset_session` earlier
  in the same action now fires SES001 (medium, CWE-384): the
  pre-login session ID an attacker may have fixated survives into
  the authenticated session. `reset_session` before the assignment
  stays silent, as do clearing the key on logout
  (`session[:user_id] = nil`), non-identity keys, an assignment
  with no login evidence in the action, and sinks named only in a
  comment or a string; a reset only after the assignment, or only
  in a different action, still fires. Ruby fixtures extended and
  covered by selftest;
  `scan --rules` lists SES001 with `php,py,rb`.
