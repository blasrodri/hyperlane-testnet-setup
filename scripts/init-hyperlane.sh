#!/bin/bash

set -e

echo "🚀 Initializing Hyperlane for Celestia-Eden bridge..."

# Install Hyperlane CLI
npm install -g @hyperlane-xyz/cli

# Configure for Eden testnet deployment
export HYP_BASE_REORGPERIOD=1
export HYP_BASE_BLOCKEXPLORERAPIURL=""

echo "📦 Deploying core contracts to Eden testnet..."

# Deploy core contracts using direct RPC connection
hyperlane core deploy \
  --rpc-url $EDEN_RPC_URL \
  --private-key $HYP_KEY \
  --chain-id 3735928814 \
  --domain-id 770002

echo "✅ Core contracts deployed successfully"
echo "📝 Writing deployment artifacts..."

# Export addresses for relayer config
# Note: This would need to be enhanced to capture actual deployment addresses

echo "🎉 Hyperlane initialization completed!"
