# Assignment 2: Solidity Programming

This contract stores a value, lets a user update it, and emits an event when it changes.

## What this contract does

- `ValueStore` starts with an initial value supplied at deployment.
- `getValue()` reads the stored value.
- `updateValue()` changes the value and emits `ValueUpdated`.
- The practice files cover Solidity types and enums.

## Use case

An application setting or counter can be stored on-chain, and an event can tell a frontend when the value changes.

## Flow

- Deploy the contract with an initial value.
- Read the value with `getValue()` without sending a transaction.
- Call `updateValue()` in a transaction to change state.
- Use the `ValueUpdated` event to observe the user, previous value, and new value.

## Files

- `src/IntegerTypes.sol`: integer types practice.
- `src/LearnEnum.sol`: enum practice.
- `src/LearnTypes.sol`: Solidity types practice.
- `src/ValueStore.sol`: main value-storage contract.
- `test/ValueStore.t.sol`: Foundry tests.

## Run

```bash
forge test
```

## Test result

- `testInitialValue`: PASS.
- `testUpdateValueEmitsEvent`: PASS.

Total: 2 passed, 0 failed.
