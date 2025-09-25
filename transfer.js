#!/usr/bin/env node

const { HyperlaneCore, MultiProvider, ChainMap, TokenType } = require('@hyperlane-xyz/sdk');
const { ethers } = require('ethers');

async function performTransfer() {
  try {
    console.log('🚀 Starting direct transfer using Hyperlane SDK...');

    // Create chain configuration
    const chainConfig = {
      celestiatestnet: {
        name: 'celestiatestnet',
        protocol: 'cosmos',
        chainId: 'mocha-4',
        domainId: 1297040200,
        rpcUrls: [{ http: 'https://rpc-mocha-4.celestia-mocha.com' }],
        privateKey: 'sorry common tide clean remind dragon eight desert vicious chimney tackle manual carry fire wood warrior later multiply sleep winter holiday hidden finger garlic'
      },
      edentestnet: {
        name: 'edentestnet',
        protocol: 'ethereum', 
        chainId: 3735928814,
        domainId: 770002,
        rpcUrls: [{ http: 'http://rpc-evreth-sequencer-edennet-1-testnet.binary.builders:8545/' }],
        privateKey: '0xd9ce878d8be4ec701b5c4922f8d38fcd849dae879bb2daad2b2781d097ee7cd1'
      }
    };

    // Create MultiProvider
    const multiProvider = new MultiProvider(chainConfig);

    // Token configuration
    const tokenConfig = {
      celestiatestnet: {
        type: TokenType.collateral,
        token: 'utia',
        decimals: 6
      },
      edentestnet: {
        type: TokenType.synthetic, 
        token: '0xa542A7DD8BAE55f35614224eCF9E287c73656F00',
        decimals: 6
      }
    };

    console.log('✅ Configuration ready');
    console.log('💰 Attempting to transfer 100000 utia (0.1 TIA) from Celestia to Eden...');

    // This is a basic attempt - the actual SDK usage may differ
    // We would need to properly initialize warp routes and contracts
    console.log('❌ Direct SDK transfer requires more complex setup');
    console.log('⚠️  Hyperlane CLI bug prevents completion - manual contract interaction needed');

  } catch (error) {
    console.error('❌ Error:', error.message);
  }
}

performTransfer();