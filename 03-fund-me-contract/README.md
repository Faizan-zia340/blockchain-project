# Assignment 3: Fund Me Contract

## Purpose

This assignment builds a crowdfunding contract. People contribute ETH, the contract records each contribution, and only the owner can withdraw the funds.

## Use Case

A project creator collects ETH through a contract. The rules are enforced in code: contributions below the minimum are rejected, and nobody except the owner can withdraw.

## Flow

- A user sends ETH through `fund()`.
- A Chainlink ETH/USD price feed checks that the contribution is worth at least 5 dollars.
- The contract records the contributor and the amount.
- When the owner calls `withdraw()`, all ETH goes to the owner and the contribution records are cleared.
- A withdrawal attempt by anyone else reverts.

## Files

- `src/FundMe.sol`: crowdfunding contract.
- `src/PriceConverter.sol`: library that converts ETH value to dollars.
- `test/FundMe.t.sol`: Foundry tests using a mock price feed, so local tests do not depend on the live Chainlink feed.

## Test

The tests cover recording a contribution, rejecting a contribution below the minimum, rejecting withdrawal by a non-owner, and allowing the owner to withdraw.

Result: 3 passed, 0 failed.

## Sepolia Stage

An earlier version was deployed on Sepolia. That version had the price feed fixed inside the contract. The Foundry version receives the price feed through the constructor, which allows a mock feed in tests and the Chainlink feed on Sepolia.
