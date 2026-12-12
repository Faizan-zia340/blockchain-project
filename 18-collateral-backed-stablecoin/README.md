# Assignment 18: Collateral-Backed Stablecoin

## Purpose

This assignment deposits collateral, values it with a price feed, mints a dollar-targeting stablecoin, and shows how a price drop affects the health factor and liquidation point.

## Use Case

A user locks WETH as collateral and receives DSC. DSC is designed to stay close to 1 dollar. If the collateral value falls too far, the position becomes unsafe and can be liquidated.

## Flow

- A user deposits 1 WETH.
- The Chainlink price feed reports an ETH price of 2000 dollars.
- The engine values the collateral at 2000 dollars.
- The user mints DSC.
- The health factor is calculated from half of the collateral value divided by the debt.
- A price drop lowers the health factor.
- When the health factor falls below 1, the position can be liquidated.

## Files

- `src/DSCEngine.sol`: collateral, minting, health factor, and liquidation logic.
- `src/DecentralizedStableCoin.sol`: DSC token.
- `src/libraries/OracleLib.sol`: price-feed safety checks.
- `test/DSCEngine.t.sol`: Foundry tests.

## Test Result

1. Deposit 1 WETH with a feed price of 2000 dollars; the collateral value was 2000 dollars. Result: PASS.
2. Mint 100 DSC; the user received 100 DSC. Result: PASS.
3. Use 1000 DSC of debt; the health factor was 1. Result: PASS.
4. Drop the price to 1000 dollars; the health factor became 0.5. Result: PASS.
5. Liquidate at a price of 1500 dollars; the liquidator received collateral and the health factor improved. Result: PASS.

Total: 3 passed, 0 failed.

The full Patrick Collins project test suite also passed earlier with 50 passed and 0 failed.
