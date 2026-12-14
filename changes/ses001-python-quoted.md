- **SES001 Python follow-up (issue #927)** — quoted
  `authenticate()`, session-write and
  `cycle_key()`/`flush()`/`auth.login()` text is now inert in the
  Python branch, matching the commented-out handling: a string
  naming the login shape no longer fires, and a quoted rotation no
  longer silences a real manual login. `auth.login(req, ...)` and
  `auth.login(self.request, ...)` are now recognised as rotating
  forms alongside `auth.login(request, ...)`. Covered by selftest.
