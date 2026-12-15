- **DOCK001 flags explicit final `USER root` / `USER 0` (fixes #1022)** —
  Dockerfiles whose final `USER` instruction is `root` or `0` (including
  `user:group` forms such as `root:root`, `0:0`, `root:app`, and
  case-insensitive variants) now fire DOCK001 (medium) at the offending
  `USER` line. Switching from `USER root` to an unprivileged user before
  the entrypoint stays silent, as do commented, quoted, line-continued,
  and heredoc `USER root` lines; the existing missing-`USER` check is
  unchanged. Added `Dockerfile_user_root` and
  `Dockerfile_root_switch_clean` fixtures and `TestIssue1022Dock001`
  selftest coverage.
