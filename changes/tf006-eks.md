- **TF006 new rule: public EKS endpoint (fixes #974)** — flags
  Terraform EKS clusters with `endpoint_public_access = true`;
  private-only endpoints stay clean. Fixtures in
  `tf_vuln.tf`/`tf_clean.tf` plus selftest coverage.
