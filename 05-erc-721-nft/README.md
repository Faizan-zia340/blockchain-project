# Assignment 5: ERC-721 NFT

## Purpose

This assignment mints two NFTs with different token IDs, transfers one NFT to another wallet, and uses `ownerOf` to verify both owners.

## Use Case

Each NFT represents a unique item, such as a character, ticket, certificate, or piece of digital art. Its token ID separates it from every other NFT in the collection.

## Flow

- The owner calls `mint`, and a new token ID is created each time.
- `ownerOf(tokenId)` returns the owner of that NFT.
- The owner sends the NFT to another wallet with `transferFrom`.
- After the transfer, the previous owner no longer owns that NFT.
- A transfer attempt without permission reverts.

## Files

- `src/LearnERC721.sol`: Kirdar NFT contract with mint, transfer, approval, pause, and freeze features.
- `test/LearnERC721.t.sol`: Foundry tests.

## Test

The tests mint token IDs 1 and 2, transfer token ID 1 to another wallet, and verify both owners. They also check that minting by a non-owner and transferring without permission revert.

Result: 3 passed, 0 failed.

## Sepolia Stage

Earlier NFT versions were deployed on Sepolia during the project work. No deployment identifiers are recorded in this README.
