- **CSRF001 ported to C# (fixes #468)** — an ASP.NET Core
  state-changing action (`[HttpPost]` / `[HttpPut]` / `[HttpPatch]` /
  `[HttpDelete]`) or minimal-API `MapPost` / `MapPut` / `MapPatch` /
  `MapDelete` handler with no antiforgery defence anywhere in the
  file now fires CSRF001 (medium), mirroring the other branches.
  `[ValidateAntiForgeryToken]`, a globally registered
  `AutoValidateAntiforgeryToken` filter, or manual `IAntiforgery`
  validation silences it; `[HttpGet]` / `MapGet` alone stay silent
  and `[IgnoreAntiforgeryToken]` still fires. C# fixtures extended
  and covered by selftest; `scan --rules` lists CSRF001 with `cs`.
