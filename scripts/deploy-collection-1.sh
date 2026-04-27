#!/bin/bash
# BraveSheepNFT — full collection deploy & mint
# Fill in the TOKEN_URI values after uploading metadata to Pinata, then run:
#   bash scripts/deploy-and-mint.sh

set -e

OWNER=0xc99579634aeee98c1bce5b799f7a0b941bd98224

# --- Metadata CIDs (fill in after Pinata upload) ---
TOKEN_URI_1=ipfs://bafkreihzwjcoaghoxjgijk2nyvilt6lqhtlzlkzuoodgmg7d3pti3uxtfa
TOKEN_URI_2=ipfs://bafkreialpjmnqu5yfn4htog56p25pxsmhx5xuvtwzxxdwmlgpzuxabfrlm

# --- Deploy ---
echo "Deploying BraveSheepNFT..."
DEPLOY_OUTPUT=$(npx hardhat run scripts/deploy.js --network polygon)
echo "$DEPLOY_OUTPUT"
CONTRACT_ADDRESS=$(echo "$DEPLOY_OUTPUT" | grep "deployed to" | awk '{print $NF}')
echo "Contract: $CONTRACT_ADDRESS"

# --- Mint ---
echo "Minting token 1 — THE GATES OF INNOCENCE..."
CONTRACT_ADDRESS=$CONTRACT_ADDRESS TOKEN_URI=$TOKEN_URI_1 RECIPIENT=$OWNER \
  npx hardhat run scripts/mint.js --network polygon

echo "Minting token 2 — THE HAND THAT FEEDS..."
CONTRACT_ADDRESS=$CONTRACT_ADDRESS TOKEN_URI=$TOKEN_URI_2 RECIPIENT=$OWNER \
  npx hardhat run scripts/mint.js --network polygon

echo "Done. Verify with:"
echo "  npx hardhat verify --network polygon $CONTRACT_ADDRESS $OWNER 100"
