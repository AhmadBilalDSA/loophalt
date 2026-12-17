# Fixture: safe Django forwarded-header shapes (issue #1141).
ALLOWED_HOSTS = ["example.com"]
USE_X_FORWARDED_HOST = False
SECURE_PROXY_SSL_HEADER = None

# USE_X_FORWARDED_HOST = True would trust X-Forwarded-Host: inert here.
NOTE = "SECURE_PROXY_SSL_HEADER = ('HTTP_X_FORWARDED_PROTO', 'https')"


def forwarded_host_enabled(settings):
    # Merely reading the values configures nothing.
    return settings.USE_X_FORWARDED_HOST
