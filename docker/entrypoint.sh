#!/bin/sh
set -e

echo "📦 Installing & building project..."

# Compile smart contracts
npx hardhat compile

echo "🚀 Deploying contracts..."

# Execute deployment logic
npx hardhat run scripts/deploy.js --network localhost

echo "✅ Deployment completed"
