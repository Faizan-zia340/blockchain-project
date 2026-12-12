# Assignment 21: Custom Cross-Chain Bridge

## Purpose

This assignment builds a bridge without Chainlink. Tokens are burned on the source chain, an authorized backend relayer carries the confirmed transfer to the destination chain, and the same amount is minted there. Each transfer ID can be processed only once.

## Use Case

A project wants its token to work on two chains. A user burns tokens on the source chain. The backend listens for the event and mints the same amount for the receiver on the destination chain. The transfer ID prevents one burn from being minted twice.

## Flow

- A user gives the source bridge a receiver, amount, and destination chain ID.
- The source bridge creates a new transfer ID.
- The source token is burned from the user balance.
- A `TransferInitiated` event is emitted.
- The backend relayer listens for the event.
- The relayer calls `completeTransfer` on the destination bridge.
- The destination bridge marks the transfer ID as processed.
- The receiver is minted the same amount.
- Reusing the same transfer ID reverts.

## Files

- `src/BridgeToken.sol`: burn-and-mint token used on both chains.
- `src/SourceBridge.sol`: source-chain burn and event logic.
- `src/DestinationBridge.sol`: relayer-only minting and replay protection.
- `test/CustomBridge.t.sol`: Foundry tests.
- `script/deploy-bridge.js`: deployment script for the source or destination side.
- `script/relayer.js`: backend relayer that listens for source events and submits destination mints.

## Test Result

1. Start with a source balance of 100 tokens and bridge 25 tokens; the source balance became 75. Result: PASS.
2. Check the transfer ID; it was 1. Result: PASS.
3. Complete the transfer through the relayer; the receiver balance became 25 tokens. Result: PASS.
4. Check the processed flag; the transfer ID was marked as processed. Result: PASS.
5. Try to complete the same transfer ID again; the transaction reverted. Result: PASS.
6. Try to complete a transfer as a non-relayer; the transaction reverted. Result: PASS.

Total: 2 passed, 0 failed.

## Real Deployment Stage

Deploying the token and bridge contracts on two testnets and running the relayer are still pending. The relayer wallet needs gas on the destination chain.
