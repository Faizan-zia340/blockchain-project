# Assignment 15: Delegate Call

This assignment runs logic-contract code against proxy storage with `delegatecall()`.

## What this contract does

- `Logic` contains the code for setting a number and message.
- `Proxy` keeps matching storage variables.
- Delegated code writes to proxy storage, not logic storage.
- Delegated code sees the original caller as `msg.sender`.

## Use case

Delegatecall is the mechanism behind many upgradeable proxy designs.

## Flow

- Deploy `Logic` and `Proxy` with matching storage layouts.
- Call the proxy setter functions.
- The proxy delegates execution to `Logic`.
- Check that proxy storage changed while logic storage stayed unchanged.

## Files

- `script/delegatecall-demo.js`: local Anvil demo script.
- `src/Logic.sol`: delegated logic contract.
- `src/Proxy.sol`: delegatecall proxy.
- `test/Proxy.t.sol`: Foundry tests.

## Run

```bash
forge test
forge build
anvil
node script/delegatecall-demo.js
```

Run Anvil in a separate terminal before the demo script.

## Test result

- `testDelegateCallUsesProxyStorageAndOriginalSender`: PASS.
- `testDelegateCallMessage`: PASS.

Total: 2 passed, 0 failed.

## When does it revert

- The proxy call reverts if the delegated call fails.
