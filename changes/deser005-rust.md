- **DESER005 new rule: Rust unsafe deserialization (fixes #480)** —
  flags `bincode::deserialize`/`deserialize_from`/
  `serde::decode_from_slice`, `serde_yaml::from_str`/`from_slice`/
  `from_reader` and `ron::from_str` on user-controlled input (high;
  dynamic data of unknown origin is medium); constant literals, empty
  input and `serde_json::from_str` stay clean. Fixtures in
  `rs_vuln.rs`/`rs_clean.rs` plus selftest coverage.
