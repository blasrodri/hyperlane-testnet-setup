# replace with any of the URLs you enabled
curl -s "${CELESTIA_RPC_PRIMARY}/status" | jq '.result.node_info.network,.result.sync_info.catching_up'
# expect: "mocha-4" and false (or true if still catching up on that RPC)

