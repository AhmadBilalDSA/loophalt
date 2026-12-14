- **TLS002 now catches `SecurityProtocolType.Tls10` in C# (fixes
  #771)** — the C# pattern covered `Tls` and `Tls11` but missed the
  `Tls10` pin, so explicitly enabling TLS 1.0 stayed silent. It now
  fires TLS002 alongside the other legacy-protocol pins; `Tls12` /
  `Tls13` stay silent. `cs_vuln.cs` fixture extended and covered by
  selftest.
