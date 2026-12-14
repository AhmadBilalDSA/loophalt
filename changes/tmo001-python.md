- **TMO001 ported to Python (fixes #1078)** — gunicorn started with
  `--timeout 0` / `--timeout=0` (subprocess/os launch calls, a
  command list, `GUNICORN_CMD_ARGS`) or `timeout = 0` in a gunicorn
  config context now fires TMO001 (medium, CWE-400): zero disables
  the worker-kill timeout entirely, so a hung or slow-loris worker
  is never recycled. A finite `--timeout 30`, a later finite
  `--timeout` overriding an earlier zero, an unrelated
  `timeout = 0`, and the pattern named only in a string or comment
  stay silent. Python fixtures extended and covered by selftest
  (`test_tmo001_py`); `scan --rules` lists TMO001 with `go,js,py`.
