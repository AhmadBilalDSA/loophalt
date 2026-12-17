- **PROXY002 (new, fixes #1141)** — Django settings that trust
  client-supplied forwarded headers now fire (high, CWE-345):
  `USE_X_FORWARDED_HOST = True` and a `SECURE_PROXY_SSL_HEADER = (...)`
  assignment in settings-shaped Python (a settings filename, or another
  known Django setting assigned in the file), one finding per setting.
  `False`/`None`, the names in comments/strings, reads, attribute
  writes, `override_settings(...)` kwargs and non-settings modules stay
  silent. Vulnerable + clean fixtures and a dedicated selftest cover
  both settings and the safe shapes; rule/fixture counts and the
  catalogue rows are updated so `scripts/check_counts.py` passes.
