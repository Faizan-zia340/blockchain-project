# Assignment 17: Wrapped Ethereum

## Purpose

This assignment deposits ETH and mints the same amount of WETH. Part of the WETH is then burned to withdraw the same amount of ETH.

## Use Case

ETH itself is not an ERC-20 token, while many DeFi contracts accept only ERC-20 tokens. WETH wraps ETH in ERC-20 form at a fixed rate of 1 ETH to 1 WETH.

## Flow

- A user deposits ETH into the WETH contract.
- The contract gives the user the same amount of WETH.
- The user can transfer WETH like an ERC-20 token.
- Withdrawal burns WETH and returns ETH.
- Sending ETH directly triggers the receive function, which performs a deposit.

## Files

- `src/WETH9.sol`: wrapped ETH contract.
- `test/WETH9.t.sol`: Foundry tests.
- `script/deploy-weth.js`: Sepolia deployment script.

## Test Result

1. Deposit 1 ETH; the WETH balance became 1. Result: PASS.
2. Withdraw 0.4 ETH; the WETH balance became 0.6. Result: PASS.
3. Transfer 0.25 WETH; the other user received 0.25 WETH. Result: PASS.
4. Send 0.5 ETH directly; the WETH balance became 0.5. Result: PASS.

Total: 4 passed, 0 failed.

## Sepolia Stage

The contract was deployed on Sepolia and a deposit was completed. Deployment identifiers are not recorded in this README.
