- **SEC007 ported to PHP (fixes #718)** — a credential in a URL
  query string now fires SEC007 (medium, CWE-598) in PHP too:
  `curl_init("https://api.example.com/x?api_key=" . $key)`,
  `file_get_contents("https://..?token={$key}")` and
  `fopen("https://..?password=..", "r")`, including a URL built
  in a variable or appended with `.=`. `file_get_contents` /
  `fopen` only count on a provable http(s) URL, so a non-URL file
  path stays silent, as do a non-sensitive query parameter
  (`?page=2`), a credential in an `Authorization` header or a POST
  body, and a method call of the same name. PHP fixtures extended
  and covered by selftest; the skill REFERENCE.md language list
  updated to match; `scan --rules` lists SEC007 with `py,js,rb,cs,go,php`.
