# Assignment 11: EIP-191 Signed Data

This contract verifies plain-text wallet signatures by recovering the signer on-chain.

## What this contract does

- It builds the EIP-191 prefixed hash for a message.
- It splits a signature into its recovery values.
- It recovers the signer address from the message and signature.
- Changing the message changes the recovered result.

## Use case

A user can prove control of a wallet by signing a login or approval message without sending a transaction.

## Flow

- The wallet signs the plain-text message.
- The message and signature are passed to the contract.
- The contract applies the EIP-191 prefix and recovers the signer.
- The recovered signer is compared with the expected signer.

## Files

- `src/EIP191Verify.sol`: EIP-191 signature verification.
- `test/EIP191Verify.t.sol`: Foundry tests.

## Run

```bash
forge test
```

## Test result

- `testMessageHash`: PASS.
- `testEthSignedMessageHash`: PASS.
- `testVerifyTrue`: PASS.
- `testRecoverSigner`: PASS.
- `testPlainTextWalletSignature`: PASS.
- `testChangedWordDoesNotVerify`: PASS.

Total: 6 passed, 0 failed.

## When does it revert

- A signature with an invalid length reverts.
- A changed word does not verify against the expected signer.
