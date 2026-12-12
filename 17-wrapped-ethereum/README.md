# Assignment 17: Wrapped Ethereum

This contract wraps ETH into an ERC-20 token at a one-to-one rate and unwraps it back to ETH.

## What this contract does

- `deposit()` mints one WETH for each ETH received.
- Sending ETH directly also wraps it through the receive function.
- `withdraw()` burns WETH and returns the same amount of ETH.
- WETH supports ERC-20 transfers and allowances.

## Use case

DeFi contracts that expect ERC-20 tokens can use WETH instead of native ETH.

## Flow

- Deposit ETH to receive WETH.
- Transfer or approve WETH like another ERC-20 token.
- Withdraw part or all of the balance.
- The contract burns the WETH and returns ETH.

## Files

- `script/deploy-weth.js`: Sepolia deployment script.
- `src/WETH9.sol`: wrapped ETH contract.
- `test/WETH9.t.sol`: Foundry tests.

## Run

```bash
forge test
node script/deploy-weth.js
```

The deployment script reads `SEPOLIA_RPC_URL` and `PRIVATE_KEY` from the local environment.

## Test result

- `testDeposit`: PASS.
- `testWithdraw`: PASS.
- `testTransfer`: PASS.
- `testReceive`: PASS.

Total: 4 passed, 0 failed.

## When does it revert

- Withdrawing or transferring more than the balance reverts.
- Spending above an allowance reverts.

## Sepolia stage

The contract was deployed on Sepolia and a deposit was completed. Deployment identifiers are not recorded in this README.
