- **TMO001 ported to Ruby (fixes #1137)** — `timeout 0` in a Unicorn
  config context (other Unicorn directives such as
  `worker_processes` / `preload_app` / `listen` alongside it, or a
  unicorn-named config file) now fires TMO001 (medium, CWE-400):
  zero disables the worker-kill timeout entirely, so a hung or
  slow-loris worker is never recycled. A finite `timeout 30`, a
  later finite timeout overriding an earlier zero, a bare
  `timeout 0` call in ordinary application code, and the directive
  named only in a comment or string stay silent. Ruby fixtures
  extended, `EXPECTED` and `PINNED_MATRIX` updated, plus a
  dedicated `test_tmo001_rb`.
