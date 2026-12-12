# Assignment 13: EIP-3009 Transfer With Authorization

## Purpose

This assignment lets a token holder sign the recipient, amount, validity window, and a unique nonce. A second wallet submits the authorization and pays gas. The authorization can be used only once.

## Use Case

A user may hold tokens but have no ETH for gas. The user signs a permission, and a relayer submits the transaction. This is a gasless transfer for the token holder.

## Flow

- The holder signs `from`, `to`, `value`, `validAfter`, `validBefore`, and `nonce`.
- The relayer submits `transferWithAuthorization` and pays gas.
- The contract checks the time window, nonce, balance, and signature.
- When every check passes, the tokens transfer and the nonce is marked as used.
- Submitting the same authorization again reverts.
- An expired authorization and a changed amount also revert.

## Files

- `src/TransferWithAuthorizationToken.sol`: EIP-3009 demo token.
- `test/TransferWithAuthorizationToken.t.sol`: Foundry tests.
- `script/eip3009-transfer.js`: Sepolia USDC transfer script.

## Test

The Foundry tests submit an authorization through a relayer, check balances, reject replay, reject an expired authorization, and reject a changed amount.

Result: 3 passed, 0 failed.

## Sepolia Stage

- Amount: 1 USDC.
- The holder paid zero gas, and the relayer paid the gas.
