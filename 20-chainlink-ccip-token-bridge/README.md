# Assignment 20: Chainlink CCIP Token Bridge

## Purpose

This assignment sends test tokens between two chains with Chainlink CCIP. The source transaction is traced through the CCIP message ID, and the destination balance is checked.

## Use Case

A user holds CCIP-BnM on Ethereum Sepolia and wants to use the token on Polygon Amoy. CCIP burns or locks tokens on the source chain, sends a message to the destination chain, and mints or releases tokens there.

## Flow

- The sender contract checks the destination-chain allowlist.
- The router quotes the LINK fee.
- The user approves the sender contract to spend the token and LINK fee.
- The sender contract approves the router to spend the token and LINK.
- The router runs `ccipSend` and returns a message ID.
- The CCIP network carries the message to the destination chain.
- The destination wallet balance is checked for CCIP-BnM.

## Network Values

- Source: Ethereum Sepolia
- Destination: Polygon Amoy
- Amoy chain selector: `16281711391670634445`

## Files

- `src/CCIPTokenSender.sol`: contract that sends tokens through the CCIP router.
- `test/CCIPTokenSender.t.sol`: Foundry tests with a mock router.
- `script/send-ccip.js`: real testnet transfer script from Sepolia to Amoy.

## Test Result

1. Quote the fee; the quote was 0.01 LINK. Result: PASS.
2. Send 0.1 token; a message ID was returned. Result: PASS.
3. Check the receiver balance; it became 0.1 token. Result: PASS.
4. Check the user token balance; it became 0.9 token. Result: PASS.
5. Check the user LINK balance; it became 0.99 LINK. Result: PASS.
6. Try to send without destination allowlist approval; the transaction reverted. Result: PASS.

Total: 2 passed, 0 failed.

## Real Transfer Stage

The contract and Foundry tests pass. The real Sepolia to Amoy transfer is still pending. Completion requires checking the source transaction, CCIP message ID, and destination balance without recording wallet or transaction identifiers in this README.
