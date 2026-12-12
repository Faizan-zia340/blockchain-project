# Assignment 13: EIP-3009 Transfer With Authorization

This assignment lets a holder sign a token transfer while a relayer submits it and pays gas.

## What this contract does

- The authorization contains the recipient, amount, validity window, and unique nonce.
- The token verifies the holder signature on-chain.
- A relayer can submit the signed authorization.
- Each nonce can be used only once.

## Use case

A user can authorize a payment without holding ETH for gas, while another wallet submits the transaction.

## Flow

- The holder signs the transfer authorization off-chain.
- The relayer submits it before expiry.
- The token checks the signature, time window, balance, and nonce.
- Tokens move and the nonce is marked as used.

## Files

- `script/eip3009-transfer.js`: Sepolia transfer script.
- `src/TransferWithAuthorizationToken.sol`: EIP-3009 demo token.
- `test/TransferWithAuthorizationToken.t.sol`: Foundry tests.

## Run

```bash
forge test
node script/eip3009-transfer.js
```

The script reads `SEPOLIA_RPC_URL`, `HOLDER_PRIVATE_KEY`, `RELAYER_PRIVATE_KEY`, and `RECIPIENT_ADDRESS` from the local environment.

## Test result

- `testRelayerSubmitsAndAuthorizationWorksOnce`: PASS.
- `testExpiredAuthorizationReverts`: PASS.
- `testChangedAmountReverts`: PASS.

Total: 3 passed, 0 failed.

## When does it revert

- Reusing the same authorization reverts.
- Submitting after expiry or before the validity start reverts.
- Changing the amount or another signed field makes the signature invalid.
- Insufficient token balance reverts.

## Sepolia stage

A 1 USDC transfer was completed on Sepolia. The holder paid zero gas and the relayer paid the gas. Deployment and transaction identifiers are not recorded in this README.
