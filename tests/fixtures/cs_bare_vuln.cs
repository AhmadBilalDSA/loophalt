// Fixture: ASP.NET Core app with no security headers at all —
// HDR001 must still fire, reported at the builder line. (The
// hardcoded password below is only so the fixture also carries a
// high-severity finding: HDR001 is medium, and the selftest requires
// every vulnerable fixture to exit 1, which needs a critical/high hit.
// This file exists because cs_vuln.cs now sets weak headers for
// HDR002 (issue #855), which correctly suppresses HDR001 there.)
var password = "s3cr3t-p@ssw0rd-2024"; // SEC002
var builder = WebApplication.CreateBuilder(args); // HDR001: no headers set
var app = builder.Build();
app.MapGet("/", () => "Hello World");
app.Run();
