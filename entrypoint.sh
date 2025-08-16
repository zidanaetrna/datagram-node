#!/bin/bash
set -e

# Check for missing license key
if [ -z "$LICENSE_KEY" ]; then
  echo "❌ LICENSE_KEY is not set. Please pass it via -e LICENSE_KEY=your_license_key"
  exit 1
fi

# Warn if wrong type of key is used
if [[ "$LICENSE_KEY" == org_* ]]; then
  echo "❌ You provided an API key instead of a license key."
  echo "➡️  Use the key from Wallet → Licenses in https://dashboard.datagram.network/wallet?tab=licenses"
  exit 1
fi

echo "✅ Starting Datagram node..."

# Prevent CubDB crash by clearing corrupted state
rm -rf ~/.datagram || true

# Start with TMPDIR fix
exec ./datagram run -- -key "$LICENSE_KEY"

