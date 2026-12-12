# Assignment 14: Low-Level Call

This assignment uses `call()` to invoke another contract and inspect success and returned data.

## What this contract does

- `CallDemo` calls functions on `Receiver`.
- It checks the success flag returned by `call()`.
- It decodes returned data from a successful call.
- It can send ETH with the call.

## Use case

Low-level calls are useful when a contract must interact with an interface that is not known at compile time.

## Flow

- Deploy `Receiver` and `CallDemo`.
- Call `setNumber()` and `setMessage()` through `call()`.
- Read the returned number through a low-level call.
- Call a failing function and observe a false success flag.

## Files

- `script/call-demo.js`: local Anvil demo script.
- `src/CallDemo.sol`: low-level call examples.
- `src/Receiver.sol`: call target contract.
- `test/CallDemo.t.sol`: Foundry tests.

## Run

```bash
forge test
forge build
anvil
node script/call-demo.js
```

Run Anvil in a separate terminal before the demo script.

## Test result

- `testCallSetNumberAndReadReturnData`: PASS.
- `testCallSetMessageAndSendEth`: PASS.
- `testCallFailureReturnsFalse`: PASS.

Total: 3 passed, 0 failed.

## When does it revert

- `sendEth()` reverts when its low-level ETH call fails.
- A failing target call returns `false` instead of bubbling up as a revert in `callFail()`.
