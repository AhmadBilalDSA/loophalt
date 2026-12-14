- **New rule TF014 — Terraform security-group egress open to
  `0.0.0.0/0` on all protocols (fixes #1064)** — the egress
  mirror of TF002: an `egress` block (or an
  `aws_security_group_rule` with `type = "egress"`) whose CIDRs
  include `0.0.0.0/0`/`::/0` with `protocol = "-1"`/`"all"` or a
  0-0/0-65535 port range now fires TF014 (high, CWE-200), since
  all-protocol egress lets a compromised instance exfiltrate
  anywhere. Scoped egress (specific ports/CIDRs), ingress
  (TF002's territory), commented-out blocks and the pattern
  named only in a string stay silent. Terraform fixtures
  extended (the clean fixture's egress is now scoped to 443)
  and covered by selftest (`TestTerraformEgressOpen`).
