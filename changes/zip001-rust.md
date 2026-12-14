- **ZIP001 ported to Rust (fixes #475)** — flags `ZipArchive::extract`
  bulk extraction and `File::create`/`fs::write` paths built from zip
  member names; extractions guarded by a canonicalize/absolutize +
  `starts_with` destination-containment check stay silent. Fixtures in
  `rs_vuln.rs`/`rs_clean.rs` plus selftest coverage.
