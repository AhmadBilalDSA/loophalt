- **New rule KUB015 — Kubernetes `windowsOptions.hostProcess: true`
  (fixes #1061)** — a Windows HostProcess container runs directly on
  the host with broad host privileges, effectively removing the
  container boundary, so `hostProcess: true` under `windowsOptions`
  (pod or container level, block or flow mapping) now fires KUB015
  (high, CWE-250). `hostProcess: false`, an absent key, a quoted
  `"true"` string, commented-out lines and the pattern named only in
  a string or text block stay silent. Kubernetes fixtures extended
  and covered by selftest (`TestKubernetesHostProcess`).
