# Assignment 5: ERC-721 NFT

This assignment mints distinct NFTs, transfers one, and checks ownership with `ownerOf()`.

## What this contract does

- `LearnERC721` gives every token a distinct token ID.
- Only the contract owner can mint.
- `ownerOf()` returns the current owner of a token ID.
- Transfers require ownership or operator approval.

## Use case

A collection can represent unique items such as characters, tickets, or certificates.

## Flow

- The owner mints token IDs 1 and 2.
- The first token is transferred to another wallet.
- `ownerOf()` confirms the new owner of token 1 and the unchanged owner of token 2.

## Files

- `src/LearnERC721.sol`: ERC-721 NFT contract.
- `test/LearnERC721.t.sol`: Foundry tests.

## Run

```bash
forge test
```

## Test result

- `testMintTwoDistinctNftsAndTransferOne`: PASS.
- `testOnlyOwnerCanMint`: PASS.
- `testUnauthorizedTransferReverts`: PASS.

Total: 3 passed, 0 failed.

## When does it revert

- Minting by a non-owner reverts.
- A transfer by someone who is neither the owner nor an approved operator reverts.
- Minting or transferring to the zero address reverts.

## Sepolia stage

Earlier NFT versions were deployed on Sepolia during the project work. Deployment identifiers are not recorded in this README.
