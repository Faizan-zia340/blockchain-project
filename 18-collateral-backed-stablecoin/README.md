# Assignment 18: Collateral-Backed Stablecoin

This stablecoin engine lets users mint DSC against collateral valued through a price feed.

## What this contract does

- Users deposit collateral into `DSCEngine`.
- The engine values collateral with a Chainlink price feed.
- Users mint DSC while keeping a healthy collateral ratio.
- Unsafe positions can be liquidated by another user.

## Use case

A borrower can receive a dollar-targeting token while keeping exposure to the deposited collateral asset.

## Flow

- Deposit collateral.
- Check its dollar value and the health factor.
- Mint DSC within the safe limit.
- If the collateral price falls too far, a liquidator repays debt and receives collateral with a bonus.

## Files

- `src/DSCEngine.sol`: collateral and minting engine.
- `src/DecentralizedStableCoin.sol`: DSC token.
- `src/libraries/OracleLib.sol`: stale price protection.
- `test/DSCEngine.t.sol`: Foundry tests.

## Run

```bash
forge test
```

## Test result

- `testDepositValueAndMint`: PASS.
- `testPriceDropHealthFactorAndLiquidationPoint`: PASS.
- `testLiquidationAfterPriceDrop`: PASS.

Total: 3 passed, 0 failed.

The full Patrick Collins project test suite also passed earlier with 50 passed and 0 failed.

## When does it revert

- Minting enough DSC to break the health factor reverts.
- Zero amounts and unsupported collateral tokens revert.
- Liquidating a healthy position reverts.
- A stale price feed reverts through `OracleLib`.
