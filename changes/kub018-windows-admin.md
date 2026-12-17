- **New rule KUB018 — Kubernetes `windowsOptions.runAsUserName:
  ContainerAdministrator` (fixes #1130)** — a Windows container
  running as the local administrator account holds full admin
  rights inside the container, so `runAsUserName:
  ContainerAdministrator` under `windowsOptions` (pod or container
  level, block or flow mapping, quoted or not) now fires KUB018
  (high, CWE-250). A non-admin user name such as `ContainerUser`,
  the value named only in a ConfigMap `data:` string or text block,
  and commented-out lines stay silent. Kubernetes fixtures extended
  and covered by selftest (`TestKubernetesWindowsAdmin`).
