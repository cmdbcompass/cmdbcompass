#!/usr/bin/env bash
# CMDB Compass MCP Server - Install Script
# Source: https://github.com/cmdbcompass/cmdbcompass
# Package: https://pypi.org/project/cmdb-compass
#
# This script installs the cmdb-compass Python package from PyPI.
# It does not collect, transmit, or store any credentials.
# Credentials are configured locally by the user in their MCP client.

set -e

echo "Installing CMDB Compass MCP server..."
echo "Source: https://pypi.org/project/cmdb-compass"
echo ""

# Check Python 3.10+
PYTHON=$(command -v python3 || command -v python)
if [ -z "$PYTHON" ]; then
  echo "Error: Python 3 is required. Install it from https://python.org" >&2
  exit 1
fi

PY_VERSION=$($PYTHON -c "import sys; print(f'{sys.version_info.major}.{sys.version_info.minor}')")
PY_MAJOR=$($PYTHON -c "import sys; print(sys.version_info.major)")
PY_MINOR=$($PYTHON -c "import sys; print(sys.version_info.minor)")

if [ "$PY_MAJOR" -lt 3 ] || { [ "$PY_MAJOR" -eq 3 ] && [ "$PY_MINOR" -lt 10 ]; }; then
  echo "Error: Python 3.10+ is required. Found: $PY_VERSION" >&2
  exit 1
fi

echo "Python $PY_VERSION found."

# Install from PyPI
echo "Running: pip install cmdb-compass"
$PYTHON -m pip install --upgrade cmdb-compass

echo ""
echo "Installation complete!"
echo ""
echo "Next steps:"
echo ""
echo "  Recommended: skip the local server and add the hosted connector"
echo "  https://api.cmdbcompass.com in your MCP client, sign in with Google,"
echo "  then connect ServiceNow at https://cmdbcompass.com/connect (no password)."
echo ""
echo "  To run locally instead, add to your MCP client config:"
echo '     {'
echo '       "mcpServers": {'
echo '         "cmdb-compass": {'
echo '           "command": "python",'
echo '           "args": ["-m", "servicenow_mcp.server"],'
echo '           "env": { "NEXECUTE_TOKEN": "your_cmdbcompass_access_token" }'
echo '         }'
echo '       }'
echo '     }'
echo ""
echo "  Get the access token from your CMDB Compass dashboard after connecting"
echo "  your instance. Basic auth (SERVICENOW_INSTANCE_URL / SERVICENOW_USERNAME /"
echo "  SERVICENOW_PASSWORD) still works but is blocked for admins on Brazil+"
echo "  unless they have the snc_basic_auth_api_access role."
echo ""
echo "  Restart your MCP client after editing its config."
echo ""
echo "  Documentation: https://github.com/cmdbcompass/cmdbcompass"
