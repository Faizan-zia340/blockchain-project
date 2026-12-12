# Assignment 1: Blockchain Fundamentals

This assignment traces a Bitcoin payment from wallet signing to block confirmation and explains how Ethereum adds smart contracts.

## What this assignment covers

- A wallet signs a transaction to prove that the owner approved the payment.
- Nodes check the signature, available balance, and double spending.
- Miners collect valid transactions and use proof of work to add a block.
- Ethereum extends the transfer model with programs that run under network-enforced rules.

## Use case

One person can send Bitcoin to another person without a bank checking or moving the payment.

## Flow

- The wallet creates and signs the transaction.
- The transaction is broadcast to network nodes.
- Nodes validate it against the current chain state.
- A miner includes it in a block and performs proof of work.
- Later blocks add confirmations and make reversal harder.

## Files

- `README.md`: theory documentation for this assignment.

## Run

This is a theory assignment, so there is no contract or test command to run.

## Test result

No contract tests apply to this theory assignment. The result is the documented payment flow and the comparison with Ethereum smart contracts.

## Key points

- Nodes enforce the rules and reject invalid transactions.
- Miners order transactions into blocks and secure the chain with proof of work.
- Confirmations show how deeply a payment is buried in the chain.
- Smart contracts let Ethereum applications enforce token, lottery, stablecoin, and bridge rules in code.
