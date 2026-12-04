# WORK MACHINE ONLY (Let's Do This).
# Aikido Endpoint Protection routes package downloads through its SafeChain proxy.
# These exports make Node, Python, Ruby, curl and git trust its CA.
# The personal Mac has no Aikido, so this file does nothing unless Aikido is installed.
# Aikido's installer may append its own marked blocks to ~/.zshrc on a work machine.
# Delete those blocks; this file replaces them.

AIKIDO_CA_DIR="/Library/Application Support/AikidoSecurity/EndpointProtection/run"
if [ -d "$AIKIDO_CA_DIR" ]; then
  export NODE_EXTRA_CA_CERTS="$AIKIDO_CA_DIR/endpoint-protection-node-combined-ca.pem"
  case "${NODE_OPTIONS:-}" in
    *--use-openssl-ca*) unset NODE_USE_SYSTEM_CA ;;
    *) export NODE_USE_SYSTEM_CA=1 ;;
  esac

  export PIP_CERT="$AIKIDO_CA_DIR/endpoint-protection-pip-combined-ca.pem"
  export REQUESTS_CA_BUNDLE="$PIP_CERT"
  export POETRY_CERTIFICATES_PYPI_CERT="$PIP_CERT"
  export UV_SYSTEM_CERTS=true

  export BUNDLE_SSL_CA_CERT="$AIKIDO_CA_DIR/endpoint-protection-ruby-combined-ca.pem"

  export SSL_CERT_FILE="$AIKIDO_CA_DIR/endpoint-protection-openssl-combined-ca.pem"
  export CURL_CA_BUNDLE="$SSL_CERT_FILE"
  # Replaces http.sslCAInfo in .gitconfig.
  export GIT_SSL_CAINFO="$SSL_CERT_FILE"
fi
unset AIKIDO_CA_DIR
