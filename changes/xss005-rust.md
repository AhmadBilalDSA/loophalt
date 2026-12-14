- **XSS005 ported to Rust (fixes #850)** — the Tera/Askama
  `| safe` filter in an inline template (`tera.render_str("{{ name | safe }}", ...)`,
  `Tera::one_off`, `add_template` / `add_raw_template`, Askama
  `#[template(source = "...")]`) now fires XSS005 (high, CWE-79):
  `safe` renders the value without escaping, so user input flowing
  into it is reflected/stored XSS. Plain `{{ name }}` interpolation,
  `| escape | safe`, a literal in the template, and a value bound as
  a literal, an allowlist match of literals, or a sanitize/escape
  call (`context.insert("bio", &ammonia::clean(bio))`) stay silent,
  as do a template string that is never rendered and a sink named
  only in a comment. `.html` template files are not scanned as Rust,
  so the port covers inline templates in `.rs` files. Rust fixtures
  extended and covered by selftest; `scan --rules` lists XSS005 with
  `js,go,py,rb,cs,php,rs`.
