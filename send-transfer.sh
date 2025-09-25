#!/bin/bash

source .env

# Send TIA transfer using Hyperlane warp CLI from celestia testnet to eden testnet only
# Use the local warp config that includes both chains

# Simple pipe approach - let it run without timeout
{
  echo "$HYP_KEY_COSMOSNATIVE"
  echo "$HYP_KEY"
} | hyperlane warp send --warp test-warp-config.yaml --origin celestiatestnet --destination edentestnet --amount 100000 --registry ./hyperlane/registry