# Assignment 6: NFT Marketplace

This marketplace takes five ERC-20 tokens from a buyer and mints a new NFT to that buyer.

## What this contract does

- `TokenToNFT` checks the buyer token allowance before purchase.
- `buyNFT()` collects five tokens and mints the NFT to the buyer.
- `buyTokens()` sells marketplace token stock for ETH at the tested rate.
- The marketplace must own the NFT contract so it can mint.

## Use case

A game or collection can sell character NFTs for its own ERC-20 token instead of ETH.

## Flow

- The buyer approves the marketplace to spend five tokens.
- The buyer calls `buyNFT()`.
- The marketplace receives five tokens.
- A new NFT is minted to the buyer and ownership is checked with `ownerOf()`.

## Files

- `script/deploy-marketplace.js`: Sepolia deployment script.
- `src/FaizyToken.sol`: ERC-20 token.
- `src/LearnERC721.sol`: ERC-721 NFT contract.
- `src/TokenToNFT.sol`: NFT marketplace contract.
- `test/TokenToNFT.t.sol`: Foundry tests.

## Run

```bash
forge test
node script/deploy-marketplace.js
```

The deployment script reads `SEPOLIA_RPC_URL` and `PRIVATE_KEY` from the local environment.

## Test result

- `testBuyNftWithFiveTokens`: PASS.
- `testBuyNftWithoutApprovalReverts`: PASS.
- `testBuyTokensRate`: PASS.

Total: 3 passed, 0 failed.

## When does it revert

- Buying without enough token approval reverts.
- Buying tokens without sending ETH reverts.
- Owner-only withdrawal functions revert for other callers.

## Sepolia stage

The clean marketplace has been deployed on Sepolia. The token, NFT, and marketplace contracts were deployed, marketplace stock was funded, and NFT contract ownership was transferred to the marketplace. A buyer approved five FAIZY, bought an NFT, and `ownerOf()` confirmed the buyer as the new NFT owner. The marketplace stock increased by the five-token payment.
