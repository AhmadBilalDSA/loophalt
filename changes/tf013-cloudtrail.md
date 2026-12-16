- **TF013 (fixes #1063)** — `enable_logging = false` inside an
  `aws_cloudtrail` resource now fires TF013 (medium, CWE-778): a
  trail with logging disabled records nothing, so the audit trail
  silently does not exist while the resource looks present in the
  plan. The check is block-scoped to `aws_cloudtrail`, so
  `enable_logging = true`, the same attribute on other resources,
  commented-out lines, and the pattern named only in a string stay
  silent. Terraform fixtures extended (`tf_vuln.tf` / `tf_clean.tf`),
  EXPECTED/PINNED_MATRIX and a `TestIssue1063Tf013` case added, and
  the README/REFERENCE rule tables and counts updated (138 rules).
