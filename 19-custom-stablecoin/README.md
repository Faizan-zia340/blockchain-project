# Assignment 19: Custom Stablecoin, Minting Fee and UUPS Upgrade

This assignment upgrades a fee-free stablecoin engine to a version that charges a flat 1-dollar minting fee to a treasury.

## What this contract does

- `DSCEngineV1` lets a borrower open a position without a minting fee.
- The UUPS proxy keeps collateral and debt during the upgrade.
- `DSCEngineV2` charges 1 dollar worth of collateral on each successful mint.
- The fee is transferred to the treasury.

## Use case

A stablecoin protocol can introduce a minting fee without forcing borrowers to close existing positions.

## Flow

- Deploy V1 behind the proxy.
- Deposit collateral and mint DSC without a fee.
- Upgrade the same proxy to V2 and set the treasury.
- Mint again and confirm the treasury receives the fee while collateral and debt remain recorded.

## Files

- `script/deploy-dscv2.js`: Sepolia deployment script.
- `src/DSCEngineV1.sol`: fee-free engine implementation.
- `src/DSCEngineV2.sol`: treasury-fee engine implementation.
- `src/DecentralizedStableCoin.sol`: DSC token.
- `src/WETH9.sol`: wrapped ETH contract.
- `src/libraries/OracleLib.sol`: stale price protection.
- `test/DSCEngineUpgrade.t.sol`: V1 to V2 upgrade test.
- `test/DSCEngineV2.t.sol`: fee and upgrade tests.

## Run

```bash
forge test
node script/deploy-dscv2.js
```

The deployment script reads `SEPOLIA_RPC_URL`, `PRIVATE_KEY`, `WETH_ADDRESS`, and `PRICE_FEED_ADDRESS` from the local environment.

## Test result

- `testMintChargesFeeToTreasury`: PASS.
- `testHealthFactorOkAfterFee`: PASS.
- `testMintWithoutFeeCollateralReverts`: PASS.
- `testOnlyOwnerCanUpgrade`: PASS.
- `testV1FeeFreeThenUpgradeToV2TreasuryFee`: PASS.

Total: 5 passed, 0 failed.

## When does it revert

- Minting without enough collateral for the fee reverts.
- Minting enough DSC to break the health factor reverts.
- An upgrade attempt by a non-owner reverts.
- A stale price feed reverts through `OracleLib`.

## Sepolia stage

The exact V1 to V2 sequence has been completed on Sepolia. V1 was deployed behind a proxy, 0.02 WETH was deposited, and 5 DSC were minted with no treasury fee. The same proxy was then upgraded to V2 with the treasury set, preserving the 0.02 WETH collateral and 5 DSC debt. Minting 1 more DSC charged the flat $1 fee to the treasury as 0.000679087171877853 WETH at the live ETH price, leaving 0.019320912828122147 WETH collateral and 6 DSC debt.
