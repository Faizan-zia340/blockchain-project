# Assignment 14: Low-Level Call

## Purpose

Contract A uses the low-level `call()` function to call contract B, checks the success flag, reads the returned data, and inspects the storage of contract B.

## Use Case

A contract sometimes needs to call another contract or send ETH when no normal interface is available. With a low-level call, the caller must check success itself, because a failed call does not automatically stop execution.

## Flow

- CallDemo builds calldata for `setNumber(42)` and calls Receiver.
- Receiver stores the number 42.
- CallDemo calls `getNumber()` and decodes the returned data.
- A message and ETH are also sent through low-level calls.
- The Receiver `fail()` function reverts, and the call returns a false success flag.

## Files

- `src/Receiver.sol`: target contract whose storage changes.
- `src/CallDemo.sol`: contract that makes the low-level calls.
- `test/CallDemo.t.sol`: Foundry tests.
- `script/call-demo.js`: Anvil demo.

## Test Result

1. Set the number to 42; Receiver stored 42. Result: PASS.
2. Read returned data from `getNumber`; the value was 42. Result: PASS.
3. Set the message to Hello; Receiver stored Hello. Result: PASS.
4. Send 0.1 ETH; the Receiver balance became 0.1 ETH. Result: PASS.
5. Call `fail()`; the success flag was false. Result: PASS.

Total: 3 passed, 0 failed.
