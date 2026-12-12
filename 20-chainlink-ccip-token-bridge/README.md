# Assignment 20: Chainlink CCIP Token Bridge

This contract sends tokens between chains through Chainlink CCIP and returns the CCIP message ID.

## What this contract does

- The owner allowlists destination chains.
- `quoteFee()` returns the LINK fee for a transfer.
- `sendTokens()` approves the router for tokens and LINK.
- The router sends the CCIP message and the contract emits its message ID.

## Use case

A token holder can move supported tokens from Sepolia to another supported testnet through Chainlink infrastructure.

## Flow

- Allow the destination chain.
- Quote the LINK fee.
- Approve the token amount and fee.
- Call `sendTokens()` through the CCIP router.
- Track the message until the destination balance increases.

## Files

- `script/send-ccip.js`: Sepolia to Amoy transfer script.
- `src/CCIPTokenSender.sol`: CCIP token sender.
- `test/CCIPTokenSender.t.sol`: Foundry tests with a mock router.

## Run

```bash
forge test
node script/send-ccip.js
```

The script reads `SEPOLIA_RPC_URL`, `PRIVATE_KEY`, `CCIP_RECEIVER`, and `CCIP_AMOUNT` from the local environment.

## Test result

- `testSendTokensReturnsMessageIdAndReceiverBalance`: PASS.
- `testDestinationNotAllowedReverts`: PASS.

Total: 2 passed, 0 failed.

## When does it revert

- Sending to a destination that is not allowlisted reverts.
- Sending zero tokens reverts.
- Changing the destination allowlist as a non-owner reverts.

## Sepolia to Amoy stage

A real CCIP transfer of 0.1 CCIP-BnM has been sent from Sepolia to Polygon Amoy. The LINK fee was paid and the Sepolia CCIP-BnM balance decreased from 1 to 0.9. Destination delivery was delayed on the Chainlink side, so the Amoy balance had not increased at the last check. The remaining proof is the destination balance reaching 0.1 CCIP-BnM.
