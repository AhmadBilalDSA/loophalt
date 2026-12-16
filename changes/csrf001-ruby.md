- **CSRF001 ported to Ruby (fixes #1074)** — a Sinatra app (classic
  `require 'sinatra'` or modular `Sinatra::Base`) with a
  POST/PUT/PATCH/DELETE route and no CSRF defence anywhere in the
  file now fires CSRF001 (medium) once, at the first state-changing
  route, mirroring the other branches. `use
  Rack::Protection::AuthenticityToken` (or `use Rack::Protection`),
  a csrf/authenticity-token helper, and SameSite=Strict session
  cookies silence it; GET-only apps, routes named only in a comment
  or a string, Rails controllers (CSRF002 territory), and client
  POST calls stay silent, while protection named only in a comment
  or a string does not silence the finding. New Sinatra vulnerable +
  clean fixtures (the vulnerable one is separate because
  `ruby_vuln.rb` names a token check for CSRF002) and selftest
  coverage; `scan --rules` lists CSRF001 with `rb`.
