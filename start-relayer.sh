#!/bin/bash

# Check prerequisites
if [ -z "$HYP_KEY" ]; then
    echo "❌ Error: HYP_KEY environment variable not set"
    exit 1
fi

if [ -z "$CELESTIA_PRIVATE_KEY" ]; then
    echo "❌ Error: CELESTIA_PRIVATE_KEY environment variable not set"
    exit 1
fi

# Set protocol-specific keys
export HYP_KEY_ETHEREUM=$HYP_KEY
export HYP_KEY_COSMOSNATIVE=$CELESTIA_PRIVATE_KEY

echo "🚀 Starting Hyperlane relayer for Celestia ↔ Eden bridge..."

# Start relayer with only local registry
hyperlane relayer \
  --registry ./hyperlane/registry \
  --chains celestiatestnet,edentestnet \
  --verbosity debug

