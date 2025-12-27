# Authorization-Governed Vault System

## Overview

This project implements a secure, authorization-governed vault architecture.
Fund custody and withdrawal authorization are intentionally separated across
two on-chain contracts to reduce trust surface and enforce explicit permissioning.

The system ensures that withdrawals:
- Are explicitly authorized off-chain
- Are validated on-chain
- Can be executed exactly once
- Cannot be replayed or duplicated

---

## Architecture

### Contracts

- **SecureVault**
  - Holds native ETH
  - Executes withdrawals
  - Relies exclusively on AuthorizationManager for permission checks

- **AuthorizationManager**
  - Validates withdrawal authorizations
  - Enforces exact-once usage
  - Tracks consumed authorizations

The vault does not perform signature verification itself.

---

## Repository Structure

```text
contracts/
  ├── SecureVault.sol
  └── AuthorizationManager.sol

scripts/
  └── deploy.js

docker/
  ├── Dockerfile
  └── entrypoint.sh

docker-compose.yml
hardhat.config.js
README.md
Running Locally
Requirements
Docker

Docker Compose

Start the system
bash
Copy code
docker-compose up --build
This will:

Start a local EVM blockchain (Anvil)

Compile smart contracts

Deploy AuthorizationManager

Deploy SecureVault with AuthorizationManager address

Output deployed contract addresses to logs

The RPC endpoint is exposed at:

dts
Copy code
http://localhost:8545
Deployment Output
During startup, the deployer logs:

Network name

Chain ID

AuthorizationManager address

SecureVault address

This makes deployment state easy to verify.

Local Validation (Step 7)
Authorization Flow (Manual Validation)
Authorization Generation (Off-chain)

A trusted coordinator generates an authorization containing:

Vault address

Chain ID

Recipient address

Withdrawal amount

Unique nonce

Authorization Submission

The user submits the authorization to the vault when requesting withdrawal

Authorization Validation

AuthorizationManager verifies:

Correct vault

Correct chain

Matching recipient and amount

Authorization not previously used

Withdrawal Execution

Internal accounting updated

Authorization marked as consumed

Funds transferred

Withdrawal event emitted

Failure Handling

Invalid or reused authorizations revert

No partial state updates occur

Each authorization is valid for exactly one successful withdrawal.

