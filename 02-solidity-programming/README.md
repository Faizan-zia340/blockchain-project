# Assignment 2: Solidity Programming

## Purpose

This assignment builds a small contract that stores a value, lets a user update it, and emits an event when it changes. It also explains the difference between reading state and sending a transaction.

## Use Case

An application setting or counter can be stored on-chain. When the value changes, an event lets a frontend learn that new data is available.

## Flow

- The contract receives an initial value when it is deployed.
- `getValue()` reads state. A read does not change the blockchain and does not require a transaction.
- `updateValue(newValue)` sends a transaction. It changes state, uses gas, and emits `ValueUpdated`.
- The event contains the user, the previous value, and the new value.

## Files

- `src/ValueStore.sol`: the main assignment contract.
- `test/ValueStore.t.sol`: Foundry tests.
- `src/LearnTypes.sol`, `src/IntegerTypes.sol`, and `src/LearnEnum.sol`: Solidity basics practice files.

## Test

The tests check the initial value, update the value from 10 to 42, and verify the emitted event.

Result: 2 passed, 0 failed.
