- **New rule KUB020 — Kubernetes volumeMount with
  `mountPropagation: Bidirectional` (fixes #1132)** — mounts
  created inside the container then propagate back to the host
  mount namespace, a documented container-escape primitive
  (especially with a hostPath volume), so it now fires KUB020
  (high, CWE-250) in both block and flow form.
  `HostToContainer` / `None`, the value named only in a ConfigMap
  `data:` string or text block, and commented-out lines stay
  silent. Kubernetes fixtures extended on both sides and covered
  by selftest (`TestKub020`).
