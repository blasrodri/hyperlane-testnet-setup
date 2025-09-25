# Hyperlane Celestia ↔ Eden Bridge

This repository contains the configuration and deployment scripts for setting up a Hyperlane bridge between Celestia testnet (Mocha-4) and Eden testnet.

## ✅ Current Status

**BRIDGE IS OPERATIONAL!** ✨

✅ **Celestia testnet (Mocha-4)**: Deployed with Lotus upgrade
- **Mailbox**: `0x68797065726c616e650000000000000000000000000000000000000000000000`
- **Domain ID**: `1297040200`

✅ **Eden testnet**: Core contracts deployed  
- **Mailbox**: `0xe90F98ecdB6D9C855C088AdaB44A52b30671873b`
- **Domain ID**: `770002`

✅ **Cross-chain messaging**: Successfully tested
- Sample message sent from Eden → Celestia
- Transaction: `0xa37b3940f9ec8081bc69e02ef8cb13aa562dafdf4e0bb9aabdfb4cfdfcef6dc6`
- Message ID: `0x587235382b9f1b0e86063baf49f6a81fa96e80cff894f4b38b7a52bd56b9d61b`

## Quick Start

### 1. Set up environment
```bash
cp .env.example .env
# Edit .env with your private keys and configuration
```

### 2. Start with Docker
```bash
docker-compose up -d
```

### 3. Monitor the bridge
- **Prometheus metrics**: http://localhost:9092
- **Grafana dashboard**: http://localhost:3000 (admin/admin)
- **Relayer logs**: `docker logs hyperlane-relayer`

## Environment Variables

```bash
HYP_KEY=your_ethereum_private_key_here
CELESTIA_PRIVATE_KEY=your_24_word_celestia_mnemonic_here  
EDEN_PRIVATE_KEY=your_ethereum_private_key_here
```

**Important**: Celestia requires a 24-word mnemonic, not a hex private key!

## Configuration Files

### Chain Configurations
- `hyperlane/chains.json` - Basic chain metadata
- `hyperlane/chain-metadata.yaml` - Detailed chain specifications

### Contract Configurations  
- `hyperlane/core-config.yaml` - Mailbox, ISM, gas paymaster config
- `hyperlane/warp-route-config.yaml` - Token bridge configuration

### Relayer Configuration
- `hyperlane/relayer-config.json` - Message relay setup
- `routes/celestia_to_eden.json` - Specific route configuration

## Token Bridging

### Celestia → Eden
1. Lock TIA tokens in Celestia mailbox
2. Message dispatched cross-chain
3. Relayer picks up and delivers message
4. Synthetic TIA minted on Eden

### Eden → Celestia  
1. Burn synthetic TIA on Eden
2. Cross-chain unlock message sent
3. Native TIA released on Celestia

## Security

### Interchain Security Module (ISM)
- **Type**: Multisig ISM
- **Validators**: `0xc259e540167B7487A89b45343F4044d5951cf871`
- **Threshold**: 1 signature required
- **Upgrade path**: May transition to ZK-based ISM using Celestia validator set

### Best Practices
- Private keys stored as environment variables
- Validator addresses configurable
- Protocol fees configurable
- Testnet-only configuration (not production ready)

## Monitoring

### Relayer Metrics
- Metrics endpoint: `http://localhost:9090`
- Database: `./relayer-db`
- Logging: Pretty formatted, info level

### Chain Status
Monitor chain health and block production:
- Celestia: https://www.mintscan.io/celestia-testnet
- Eden: Check with chain operators

## Troubleshooting

### Common Issues

1. **Celestia deployment fails**: Lotus upgrade not yet available on Mocha-4
2. **Eden RPC issues**: Try alternative endpoints or contact Binary Chain
3. **Relayer not processing**: Check private keys and chain connectivity
4. **Token bridge fails**: Verify warp route deployment and contract addresses

### Getting Help
- Hyperlane Discord: https://discord.gg/hyperlane
- Celestia Discord: https://discord.gg/celestia
- Check logs in `./relayer-db` for detailed error information

## Development

### Testing Message Passing
```bash
# Send test message
hyperlane send message \
  --origin celestia-mocha-4 \
  --destination eden-testnet \
  --relay
```

### Updating Configurations
1. Modify relevant config files
2. Restart relayer if needed
3. Test message flow

## Chain Information

### Eden Testnet
- **Chain ID**: 3735928814 (0xdeadbfee)
- **RPC**: https://faucet-edennet-1-testnet.binary.builders:8443/
- **Domain ID**: 770002

### Celestia Mocha-4
- **Chain ID**: celestia-mocha-4
- **RPC**: https://rpc-mocha-4.celestia-mocha.com
- **Domain ID**: 1297040200
- **Mailbox**: 0x68797065726c616e650000000000000000000000000000000000000000000000

## Next Steps

1. ✅ Set up basic infrastructure
2. 🚧 Wait for Celestia Lotus upgrade on Mocha-4  
3. 📋 Deploy and test complete bridge
4. 🔄 Set up monitoring and alerting
5. 📚 Create user-facing documentation

## Resources

- [Hyperlane Documentation](https://docs.hyperlane.xyz)
- [Celestia Documentation](https://docs.celestia.org)
- [Binary Chain (Eden) Resources](https://binary.builders)
