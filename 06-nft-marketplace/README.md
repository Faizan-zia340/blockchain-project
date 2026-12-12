# Assignment 6: NFT Marketplace

## Purpose

This assignment builds a minting marketplace. A user approves 5 ERC-20 tokens, pays the marketplace, and receives a newly minted NFT.

## Use Case

In the Kirdar project, a user buys a character NFT with tokens. Payment and NFT delivery happen in one transaction: the marketplace takes the payment first and then mints the NFT for the buyer.

## Flow

- The buyer approves the marketplace to spend 5 FAIZY.
- The buyer calls `buyNFT`.
- The marketplace collects 5 FAIZY through `transferFrom`.
- The marketplace asks the NFT contract to mint a new NFT for the buyer.
- The test checks the buyer token balance, the marketplace token balance, and the NFT owner.
- Buying without approval reverts.

## Files

- `src/TokenToNFT.sol`: marketplace contract.
- `src/FaizyToken.sol`: ERC-20 payment token.
- `src/LearnERC721.sol`: NFT contract.
- `test/TokenToNFT.t.sol`: Foundry tests.
- `script/deploy-marketplace.js`: deployment script for the clean version.

## Test

The tests buy an NFT for 5 FAIZY, confirm that the payment reaches the marketplace, and confirm that the buyer becomes the NFT owner. Buying without approval reverts. The `buyTokens` rate is also checked: 0.001 ETH buys 100 FAIZY.

Result: 3 passed, 0 failed.

## Sepolia Stage

An earlier marketplace was deployed on Sepolia, but that deployment had a decimals bug in `buyTokens`. The code in this folder is corrected and proven by tests. Deploying this clean version on Sepolia is still pending.
