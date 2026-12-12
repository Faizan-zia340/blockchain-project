# Assignment 16: UUPS Upgradeable Proxy

## Purpose

This assignment deploys a counter behind a UUPS proxy, sets a value through the proxy, and upgrades to a second implementation that adds a function. The proxy must keep the same address and preserve the old value.

## Use Case

A live contract may need a bug fix or a new feature without giving users a new address. The proxy address stays the same, the implementation changes behind it, and the data remains in the proxy.

## Flow

- The BoxV1 implementation is deployed.
- An ERC1967 proxy is created with BoxV1 and initialized with the value 42.
- A user sets the number to 100 through the proxy.
- The owner upgrades the proxy to the BoxV2 implementation.
- The proxy address stays the same, and the number remains 100.
- The new BoxV2 `increment` function changes the number to 101.
- An upgrade attempt by a non-owner reverts.

## Files

- `src/BoxV1.sol`: first implementation.
- `src/BoxV2.sol`: second implementation with the new `increment` function.
- `src/ERC1967ProxyImport.sol`: proxy import helper.
- `test/BoxUpgrade.t.sol`: Foundry tests.
- `script/uups-demo.js`: Anvil demo.

## Test Result

1. Initialize with 42; the proxy number became 42. Result: PASS.
2. Set the value to 100; the proxy number became 100. Result: PASS.
3. Upgrade to BoxV2; the proxy address stayed the same. Result: PASS.
4. Check the number after the upgrade; it remained 100. Result: PASS.
5. Run the new `increment` function; the number became 101. Result: PASS.
6. Try to upgrade as a non-owner; the transaction reverted. Result: PASS.

Total: 2 passed, 0 failed.
