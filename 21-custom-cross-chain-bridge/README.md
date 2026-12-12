# Assignment 21: Custom Cross-Chain Bridge

This bridge burns tokens on a source chain and mints the matching amount on a destination chain through an authorized relayer.

## What this contract does

- `SourceBridge` burns tokens and emits a transfer event with a unique ID.
- The backend relayer watches for confirmed source events.
- `DestinationBridge` accepts completion only from the authorized relayer.
- Processed transfer IDs cannot be minted again.

## Use case

A project can move its own token between chains without using Chainlink CCIP, while accepting trust in its relayer.

## Flow

- A user calls `bridgeTokens()` on the source chain.
- The source bridge burns the amount and emits the transfer ID.
- The relayer submits the transfer on the destination chain.
- The destination bridge marks the ID processed and mints to the receiver.

## Files

- `script/deploy-bridge.js`: source or destination deployment script.
- `script/relayer.js`: backend relayer script.
- `src/BridgeToken.sol`: burn-and-mint bridge token.
- `src/DestinationBridge.sol`: destination-chain mint logic.
- `src/SourceBridge.sol`: source-chain burn logic.
- `test/CustomBridge.t.sol`: Foundry tests.

## Run

```bash
forge test
node script/deploy-bridge.js source
node script/deploy-bridge.js destination
node script/relayer.js
```

The scripts read `SOURCE_RPC_URL`, `DESTINATION_RPC_URL`, `PRIVATE_KEY`, `RELAYER_PRIVATE_KEY`, `SOURCE_BRIDGE`, and `DESTINATION_BRIDGE` from the local environment as needed.

## Test result

- `testBurnRelayMintAndReplayProtection`: PASS.
- `testOnlyRelayerCanComplete`: PASS.

Total: 2 passed, 0 failed.

## When does it revert

- Completing the same transfer ID twice reverts.
- Completion by anyone other than the authorized relayer reverts.
- Bridging zero tokens or to the zero address reverts.

## Testnet stage

The bridge has been deployed on Ethereum Sepolia and Polygon Amoy. A total of 100 bridge tokens were minted on Sepolia. Then 25 tokens were burned on Sepolia, leaving a source balance of 75. The authorized relayer completed transfer ID 1 on Amoy and minted 25 tokens to the receiver. The transfer was marked processed, and replaying the same transfer ID was blocked.
