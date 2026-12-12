# Assignment 10: Multisignature Wallet

## Purpose

This assignment builds a wallet with three owners. A payment executes only after two different owners approve it. One approval is not enough, and a payment can execute only once.

## Use Case

Team or company funds should not be controlled by one person. A multisignature wallet releases funds only when the required owners agree, so one compromised account cannot move the funds alone.

## Flow

- The wallet is created with three owners and a threshold of 2.
- One owner submits a transaction.
- Two different owners confirm the transaction.
- Execution with only one confirmation reverts.
- After two confirmations, execution sends the payment.
- The same transaction cannot execute again.
- The same owner cannot confirm twice.
- A non-owner cannot submit or confirm a transaction.

## Files

- `src/SimpleMultiSigWallet.sol`: multisignature wallet.
- `src/TestToken.sol`: small ERC-20 token used for the token payment test.
- `test/SimpleMultiSigWallet.t.sol`: Foundry tests.

## Test

The tests cover an ETH payment, a payment of 50 TEST tokens, rejection with one approval, rejection of a duplicate confirmation, single execution, and rejection of submission or confirmation by a non-owner.

Result: 6 passed, 0 failed.

## Earlier Remix Test

The wallet was also tested earlier in Remix, where a 0.5 ETH payment executed after 2-of-3 confirmations.
