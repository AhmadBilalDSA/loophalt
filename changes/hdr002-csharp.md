- **HDR002 ported to C# (fixes #855)** — ASP.NET
  `Response.Headers.Add` / `Append` and the
  `Response.Headers["Name"] = "value"` indexer form in a served app
  (minimal-API builder, `app.Use` middleware, or a controller) now
  fire HDR002 (medium, CWE-693) for the same weak values as the
  js/py/go branches: HSTS `max-age` below one year (or missing), a
  CSP containing `'unsafe-inline'` / `'unsafe-eval'`, and an
  X-Frame-Options value other than DENY / SAMEORIGIN. Strong values,
  a weak value named only in a comment, and a non-served class stay
  silent. C# fixtures extended (plus a bare-app fixture keeping
  HDR001 pinned for C#, since weak headers in `cs_vuln.cs` now
  correctly suppress it there) and covered by selftest;
  `scan --rules` lists HDR002 with `js,py,go,php,rb,cs`.
