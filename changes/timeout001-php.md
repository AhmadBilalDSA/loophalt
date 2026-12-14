- **TIMEOUT001 ported to PHP (fixes #304)** — `curl_init` with no
  `CURLOPT_TIMEOUT` / `CURLOPT_CONNECTTIMEOUT` anywhere in the file,
  and `file_get_contents` on a URL with no stream-context timeout,
  now fire TIMEOUT001 (medium, CWE-400). A `CURLOPT_TIMEOUT` /
  `CURLOPT_CONNECTTIMEOUT` set via `curl_setopt`, or a stream context
  with a `timeout`, stays silent. PHP fixtures extended and covered
  by selftest; `scan --rules` lists TIMEOUT001 with
  `py,rb,js,rs,cs,go,php`.
