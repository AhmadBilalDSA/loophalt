# Fixture: Django settings trusting forwarded headers (issue #1141).
# Both settings let a client that can reach Django directly (no proxy
# overwriting the headers) poison the host/scheme Django believes in.
ALLOWED_HOSTS = ["example.com"]
USE_X_FORWARDED_HOST = True  # PROXY002
SECURE_PROXY_SSL_HEADER = ("HTTP_X_FORWARDED_PROTO", "https")  # PROXY002
