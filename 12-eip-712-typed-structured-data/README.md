# Assignment 12: EIP-712 Typed Structured Data

This contract verifies a typed payment signature containing a recipient and amount.

## What this contract does

- The payment structure contains `recipient` and `amount`.
- The EIP-712 domain identifies the application, chain, and verifying contract.
- The contract recovers the signer from the typed-data digest.
- Changing the recipient or amount invalidates the signature.

## Use case

A wallet can show readable payment fields before signing, reducing the risk of approving unclear data.

## Flow

- Build the payment message with recipient and amount.
- Sign it with the EIP-712 domain.
- Pass the message fields and signature to the contract.
- The contract recovers and compares the signer.

## Files

- `script/eip712-demo.js`: local Anvil demo script.
- `src/EIP712Verify.sol`: EIP-712 payment verification.
- `test/EIP712Verify.t.sol`: Foundry tests.

## Run

```bash
forge test
forge build
anvil
node script/eip712-demo.js
```

Run Anvil in a separate terminal before the demo script.

## Test result

- `testPaymentSignatureVerifies`: PASS.
- `testChangedAmountDoesNotVerify`: PASS.
- `testChangedRecipientDoesNotVerify`: PASS.

Total: 3 passed, 0 failed.
