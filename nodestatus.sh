#!/bin/bash

# Bitcoin_blockchain_data
chain=$(bitcoin-cli getblockchaininfo)
mempool=$(bitcoin-cli getmempoolinfo)
peers=$(bitcoin-cli getconnectioncount)

# Blockheight
height=$(echo "$chain" | jq .blocks)
headers=$(echo "$chain" | jq .headers)

# Progress (%)
progress=$(echo "$chain" | jq .verificationprogress)
progress_percent=$(printf "%.2f%%" "$(echo "$progress * 100" | bc -l)")

# Node_type (mainnet, testnet, signet, regtest)
network=$(echo "$chain" | jq -r .chain)

# Mempool
txs=$(echo "$mempool" | jq .size)
usage=$(echo "$mempool" | jq .usage)
bytes=$(echo "$mempool" | jq .bytes)

# Freerate (sat/vB)
minfee=$(echo "$mempool" | jq .minfeerate)
maxfee=$(echo "$mempool" | jq .maxfeerate)
minvb=$(printf "%.0f" "$(echo "$minfee * 1000" | bc -l)")
maxvb=$(printf "%.0f" "$(echo "$maxfee * 1000" | bc -l)")

# display
echo "$(date)"
echo "Chain Status"
echo "--------------------------------------------"
echo "Height:      $height"
echo "Progress:    $progress_percent"
echo "Headers:     $headers"
echo "Node:        $network"

echo "Mempool"
echo "--------------------------------------------"
echo "Txs:         $txs"
echo "Usage:       ${usage} bytes"
echo "Bytes:       ${bytes} bytes"
echo "Fee min/max: min $minvb max $maxvb sats/vB"

echo "Peers: $peers connected"