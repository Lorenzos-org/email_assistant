#!/bin/bash
# setup-credentials.sh
# Retrieve Composio/Rube API key from Bitwarden and set as environment variable
#
# Usage:
#   source ./setup-credentials.sh
#   # or
#   eval $(./setup-credentials.sh)

set -e

# --- Configuration ---
# Name of the secret in Bitwarden (adjust to match your vault)
BW_SECRET_NAME="COMPOSIO_API_KEY"
# If using bws (Bitwarden Secrets Manager), set your project ID
BWS_PROJECT_ID=""  # Fill in your project ID if using bws

# --- Method 1: Bitwarden CLI (bw) ---
get_secret_bw() {
    # Check if bw is unlocked
    BW_STATUS=$(bw status 2>/dev/null | python3 -c "import sys,json; print(json.load(sys.stdin)['status'])" 2>/dev/null || echo "unknown")

    if [ "$BW_STATUS" = "locked" ]; then
        echo "# bw is locked. Unlocking..."
        # Prompt for master password (or use session key if you have one)
        export BW_SESSION=$(bw unlock --raw)
    fi

    # Search for the secret
    SECRET=$(bw get item "$BW_SECRET_NAME" --session "$BW_SESSION" 2>/dev/null | \
        python3 -c "import sys,json; print(json.load(sys.stdin)['login']['password'])" 2>/dev/null)

    if [ -n "$SECRET" ]; then
        echo "export COMPOSIO_API_KEY='$SECRET'"
        return 0
    else
        echo "# Secret '$BW_SECRET_NAME' not found in Bitwarden vault" >&2
        return 1
    fi
}

# --- Method 2: Bitwarden Secrets Manager (bws) ---
get_secret_bws() {
    if [ -z "$BWS_PROJECT_ID" ]; then
        echo "# Set BWS_PROJECT_ID in this script first" >&2
        echo "# List projects: bws run list projects" >&2
        return 1
    fi

    # Get access token from environment or prompt
    if [ -z "$BWS_ACCESS_TOKEN" ]; then
        echo "# Set BWS_ACCESS_TOKEN environment variable first" >&2
        echo "# Get token from: https://vault.bitwarden.com > Secrets Manager > Service Accounts" >&2
        return 1
    fi

    SECRET=$(bws run get secret "$BW_SECRET_NAME" --access-token "$BWS_ACCESS_TOKEN" 2>/dev/null | \
        python3 -c "import sys,json; print(json.load(sys.stdin)['value'])" 2>/dev/null)

    if [ -n "$SECRET" ]; then
        echo "export COMPOSIO_API_KEY='$SECRET'"
        return 0
    else
        echo "# Secret '$BW_SECRET_NAME' not found in Bitwarden Secrets Manager" >&2
        return 1
    fi
}

# --- Main ---
# Try bws first (non-interactive), fall back to bw
if [ -n "$BWS_ACCESS_TOKEN" ]; then
    get_secret_bws
else
    get_secret_bw
fi
