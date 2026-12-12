# Assignment 16: UUPS Upgradeable Proxy

This assignment upgrades a counter implementation while keeping the same proxy and stored value.

## What this contract does

- `BoxV1` provides initialization and `setNumber()`.
- The ERC1967 proxy stores the state.
- `BoxV2` adds `increment()`.
- Only the owner can authorize an upgrade.

## Use case

An application can fix or extend logic without asking users to move to a new contract address.

## Flow

- Deploy `BoxV1` behind the proxy and initialize it.
- Set a value through the proxy.
- Upgrade the proxy to `BoxV2`.
- Confirm the address and value stayed the same and `increment()` works.

## Files

- `script/uups-demo.js`: local Anvil demo script.
- `src/BoxV1.sol`: first implementation.
- `src/BoxV2.sol`: upgraded implementation.
- `src/ERC1967ProxyImport.sol`: proxy import helper.
- `test/BoxUpgrade.t.sol`: Foundry tests.

## Run

```bash
forge test
forge build
anvil
node script/uups-demo.js
```

Run Anvil in a separate terminal before the demo script.

## Test result

- `testUpgradePreservesAddressAndValueAndAddsFunction`: PASS.
- `testNonOwnerCannotUpgrade`: PASS.

Total: 2 passed, 0 failed.

## When does it revert

- An upgrade attempt by a non-owner reverts.
