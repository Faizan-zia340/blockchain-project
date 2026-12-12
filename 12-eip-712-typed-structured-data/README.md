# Assignment 12: EIP-712 Typed Structured Data

## Purpose

This assignment signs a payment message containing a recipient and an amount. The domain identifies the chain and verifying contract, and the signature is verified on-chain.

## Use Case

A wallet should clearly show who will receive a payment and how much will be paid. EIP-712 gives every field a name and type, so the user does not sign a blind hash.

## Flow

- The Payment struct contains `recipient` and `amount`.
- The domain contains the application name, version, chain ID, and verifying contract.
- The wallet signs the typed data formed from the domain and Payment struct.
- The contract rebuilds the same digest and recovers the signer.
- Changing the amount or recipient makes verification fail.
- The domain prevents replay on another chain or through another contract.

## Files

- `src/EIP712Verify.sol`: verifies payment typed data.
- `test/EIP712Verify.t.sol`: Foundry tests.
- `script/eip712-demo.js`: Anvil deployment, signing, and verification demo.

## Test

The tests cover a correct payment signature, a changed amount returning false, and a changed recipient returning false.

Result: 3 passed, 0 failed.
