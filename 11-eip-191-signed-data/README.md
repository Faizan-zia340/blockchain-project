# Assignment 11: EIP-191 Signed Data

## Purpose

This assignment signs a plain-text message with a wallet and verifies it in a contract by recovering the signer. Changing one word must make the signature fail to match the expected signer.

## Use Case

A user can prove wallet ownership or log in by signing a message instead of sending a password. The contract recovers the signer from the signature and checks that the message came from the expected wallet.

## Flow

- The message is plain text, such as `Hello Faizy`.
- The wallet signs the message with the EIP-191 prefix, which includes the message length.
- The contract rebuilds the same hash.
- `ecrecover` extracts the signer from the signature.
- The signature is valid when the recovered signer matches the expected signer.
- Changing one word in the message makes the recovered signer fail to match.

## Files

- `src/EIP191Verify.sol`: verifies plain-text messages and message hashes.
- `test/EIP191Verify.t.sol`: Foundry tests.

## Test

The tests cover the earlier message-hash vector, a plain-text wallet signature, signer recovery, and a changed word returning false during verification.

Result: 6 passed, 0 failed.
