# Assignment 19: Custom Stablecoin, Minting Fee and UUPS Upgrade

## Purpose

This assignment first opens a borrower position in V1 with no mint fee. The engine is then upgraded to V2 through UUPS, adding a flat 1-dollar mint fee paid to a treasury. The proxy, collateral, and debt must remain unchanged through the upgrade.

## Use Case

A protocol may launch a simple version first and add a mint fee later for revenue. Users keep using the same proxy, while V2 runs behind it and existing positions remain intact.

## Flow

- DSCEngineV1 is deployed behind a proxy.
- A user deposits 1 WETH and mints 100 DSC.
- V1 charges no mint fee, so the treasury receives nothing.
- The owner upgrades the proxy to DSCEngineV2 and sets the treasury.
- The proxy address stays the same.
- The user collateral remains 1 WETH and the debt remains 100 DSC.
- The user mints another 10 DSC.
- At an ETH price of 2000 dollars, the 1-dollar fee equals 0.0005 WETH.
- The fee is taken from the user collateral and sent to the treasury.

## Files

- `src/DSCEngineV1.sol`: fee-free first version.
- `src/DSCEngineV2.sol`: upgraded version with the treasury mint fee.
- `src/DecentralizedStableCoin.sol`: DSC token.
- `src/WETH9.sol`: wrapped ETH contract.
- `src/libraries/OracleLib.sol`: price-feed safety checks.
- `test/DSCEngineUpgrade.t.sol`: V1 to V2 upgrade proof.
- `test/DSCEngineV2.t.sol`: V2 behavior tests.
- `script/deploy-dscv2.js`: earlier Sepolia deployment script.

## Test Result

1. In V1, deposit 1 WETH and mint 100 DSC; the collateral remained 1 WETH. Result: PASS.
2. Check the treasury balance in V1; it remained 0. Result: PASS.
3. Upgrade to V2; the proxy address stayed the same. Result: PASS.
4. Check the position after the upgrade; collateral remained 1 WETH and debt remained 100 DSC. Result: PASS.
5. Mint 10 DSC in V2; the treasury received a 0.0005 WETH fee. Result: PASS.
6. Check the position after the fee; collateral became 0.9995 WETH and the DSC balance became 110. Result: PASS.
7. Run the direct V2 tests for the treasury fee, health factor, missing fee collateral revert, and non-owner upgrade revert. Result: PASS.

Total: 5 passed, 0 failed.

## Sepolia Stage

An earlier V2 was deployed directly on Sepolia and sent its fee to the owner. The exact V1 to V2 sequence with the fee paid to a treasury is proven by the Foundry tests. Running that exact sequence on Sepolia would require a new proxy deployment and is still pending.
