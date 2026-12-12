# Assignment 1: Blockchain Fundamentals

## Purpose

This assignment explains the journey of a Bitcoin payment, from wallet signing to block confirmation, and shows how Ethereum extends the model with smart contracts.

## Use Case

One person sends Bitcoin to another person without a bank in the middle. The network checks that the sender owns the Bitcoin and has not already spent it elsewhere.

## Bitcoin Payment Flow

- The wallet creates a transaction and signs it with the private key. The signature proves that the owner approved the payment.
- The transaction is broadcast to network nodes.
- Each node checks the signature, the available balance, and whether the same Bitcoin is being spent twice.
- A miner collects valid transactions into a block.
- The miner performs proof of work. This makes changing an old block difficult and expensive.
- The block is added to the chain. As more blocks are added after it, the payment receives more confirmations.

## Roles of Nodes and Miners

Nodes enforce the rules. They reject transactions with invalid signatures, insufficient balance, or a double spend.

Miners build blocks and use proof of work to add them to the chain. They receive a block reward and transaction fees for this work.

## How Ethereum Differs

Bitcoin mainly transfers digital money. Ethereum adds smart contracts, which are programs that run on the blockchain. Tokens, NFTs, lotteries, stablecoins, and bridges can then follow rules written in code and enforced by the network.

## Result

This assignment is documentation only and has no contract code. It introduces the wallet, signature, node, block, confirmation, and smart contract concepts used in the remaining assignments.
