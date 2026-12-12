# Assignment 4: ERC-20 Token

## Purpose

This assignment creates a fungible token. Fungible means every token has the same value, in the same way that every 100-rupee note has the same face value.

## Use Case

An application or game can use an ERC-20 token as its internal currency. A user can transfer tokens and can also allow a contract to spend a limited amount.

## Flow

- The owner creates tokens with `mint`.
- A user sends tokens to another wallet with `transfer`.
- A user grants a spender a limited allowance with `approve`.
- The spender moves tokens within that allowance with `transferFrom`.
- Trying to spend more than the approved amount reverts.

## Files

- `src/FaizyToken.sol`: Faizy Token (FAIZY), built with OpenZeppelin ERC20 and Ownable.
- `test/FaizyToken.t.sol`: Foundry tests.
- `src/LearnERC20Only.sol` and `src/LearnERC20Ownable.sol`: practice files.

## Test

The tests cover a transfer between two wallets, a limited `transferFrom` after approval, rejection above the allowance, and rejection when a non-owner tries to mint.

Result: 4 passed, 0 failed.

## Sepolia Stage

The token was deployed on Sepolia during the earlier project work. No deployment identifiers are recorded in this README.
