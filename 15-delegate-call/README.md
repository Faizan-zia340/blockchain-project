# Assignment 15: Delegate Call

## Purpose

Contract A uses `delegatecall()` to run code from contract B. Both contracts use matching storage layouts. The test compares stored values and records which sender the delegated code sees as `msg.sender`.

## Use Case

A proxy runs implementation code while keeping data in the proxy. This allows the implementation to change while user data remains stored in the proxy.

## Flow

- Proxy and Logic store `number`, `message`, and `lastSender` in the same order.
- A user calls `setNumber(42)` on Proxy.
- Logic code runs, but the number is written to Proxy storage.
- The Logic contract still stores 0 as its own number.
- Delegated code sees the original user as `msg.sender`, not Proxy.
- The same behavior is checked with a message.

## Files

- `src/Logic.sol`: contract containing the delegated code.
- `src/Proxy.sol`: contract that performs the delegatecall.
- `test/Proxy.t.sol`: Foundry tests.
- `script/delegatecall-demo.js`: Anvil demo.

## Test Result

1. Set the number to 42 through Proxy; Proxy stored 42. Result: PASS.
2. Check the Logic number; it remained 0. Result: PASS.
3. Check the sender inside delegated code; it was the original user. Result: PASS.
4. Set the message to Hello through Proxy; Proxy stored Hello. Result: PASS.
5. Check the Logic message; it remained empty. Result: PASS.

Total: 2 passed, 0 failed.
