# Assignment 3: Fund Me Contract

This crowdfunding contract records ETH contributions and lets only the owner withdraw them.

## What this contract does

- `fund()` accepts ETH and records the contributor and amount.
- A Chainlink ETH/USD price feed checks the contribution value.
- `withdraw()` sends the contract balance to the owner and clears contribution records.
- The price feed is supplied through the constructor so tests can use a mock feed.

## Use case

A project creator can collect ETH through rules enforced by the contract instead of manually tracking contributors.

## Flow

- A user calls `fund()` with ETH.
- The contract converts the amount to dollars through the price feed.
- Contributions worth at least 5 dollars are recorded.
- The owner calls `withdraw()` to collect the funds and clear the records.

## Files

- `src/FundMe.sol`: crowdfunding contract.
- `src/PriceConverter.sol`: ETH to dollar conversion library.
- `test/FundMe.t.sol`: Foundry tests with a mock price feed.

## Run

```bash
forge test
```

## Test result

- `testFundRecordsContribution`: PASS.
- `testFundBelowMinimumReverts`: PASS.
- `testOnlyOwnerCanWithdraw`: PASS.

Total: 3 passed, 0 failed.

## When does it revert

- A contribution below the 5-dollar minimum reverts.
- A withdrawal attempt by anyone other than the owner reverts with `FundMe__NotOwner`.
- The withdrawal reverts if the ETH transfer to the owner fails.

## Sepolia stage

An earlier version was deployed on Sepolia with the price feed fixed inside the contract. The Foundry version receives the feed through the constructor, which allows a mock feed in tests and the Chainlink feed on Sepolia.
