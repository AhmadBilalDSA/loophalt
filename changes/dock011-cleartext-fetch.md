- **New rule DOCK011 — Dockerfile fetches code/packages over
  cleartext `http://` (fixes #1072)** — `git clone http://…`,
  `pip install --index-url http://…` (also `--extra-index-url`, the
  `=` form, `python -m pip` and `-i`), an npm/yarn registry set to
  `http://…` (`config set registry` / `--registry`) and an apt
  `deb http://…` source let any network-path attacker substitute
  the code baked into the image, with no TLS to disable in the
  first place, so they now fire DOCK011 (high, CWE-319). The
  `https://` forms, a bare `http://` in a comment or `LABEL`, a
  commented-out `RUN` and the pattern named only in a string stay
  silent. Dockerfile fixtures extended and covered by selftest
  (`TestDock011CleartextFetch`).
