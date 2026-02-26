from .observability import setup_observability

# Initialize OpenTelemetry on package load
setup_observability()
