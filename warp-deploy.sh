#!/bin/bash

# Check prerequisites  
if [ -z "$HYP_KEY" ]; then
    echo "❌ Error: HYP_KEY environment variable not set"
    echo "Please set your private key: export HYP_KEY='<your_private_key>'"
    exit 1
fi

if [ -z "$CELESTIA_PRIVATE_KEY" ]; then
    echo "❌ Error: CELESTIA_PRIVATE_KEY environment variable not set"
    echo "Please set Celestia private key: export CELESTIA_PRIVATE_KEY='<celestia_private_key>'"
    exit 1
fi

# Update Celestia RPC if specified
if [ -n "$CELESTIA_RPC_PRIMARY" ]; then
    echo "📝 Updating Celestia RPC endpoint to: $CELESTIA_RPC_PRIMARY"
    sed -i.bak "s|https://public-celestia-mocha4-consensus.numia.xyz:26657|$CELESTIA_RPC_PRIMARY|g" "./hyperlane/registry/chains/celestiatestnet/metadata.yaml"
fi

echo "🚀 Deploying Hyperlane Warp Route for TIA bridging..."

# Set protocol-specific environment variables
export HYP_KEY_ETHEREUM=$HYP_KEY
export HYP_KEY_COSMOSNATIVE=$CELESTIA_PRIVATE_KEY

# Deploy warp route with protocol env vars
hyperlane warp deploy \
  --config ./hyperlane/warp-route-config.yaml \
  --registry ./hyperlane/registry
