# Assignment 7: Factory Contract

## Purpose

This assignment builds a factory that deploys a new ERC-20 token, NFT collection, and marketplace in one transaction. The factory also records each project so its creator can find it later.

## Use Case

A creator wants to launch a project similar to Kirdar without deploying three contracts separately. One factory call prepares the token, NFT collection, and shop.

## Flow

- The creator provides the token name, symbol, supply, shop stock, NFT name, NFT symbol, and NFT price.
- The factory deploys the token, NFT collection, and marketplace.
- The shop receives its token stock, and the remaining tokens go to the creator.
- NFT ownership goes to the marketplace so the shop can mint NFTs.
- Token and marketplace ownership go to the creator.
- The factory records the creator and the project contracts.
- The creator can read the recorded project through `getCreatorProject`.

## Files

- `src/KirdarFactory.sol`: factory contract, including ProjectToken, ProjectNFT, and ProjectShop.
- `src/FaizyToken.sol`, `src/LearnERC721.sol`, and `src/TokenToNFT.sol`: project contracts used by the marketplace design.
- `test/KirdarFactory.t.sol`: Foundry tests.
- `script/deploy-factory.js`: deployment script.

## Test

The tests create a project in one transaction, verify the creator record, shop stock, creator balance, and ownership, and then buy an NFT through the created shop.

Result: 2 passed, 0 failed.

## Sepolia Stage

An earlier factory version was tested in a local virtual machine. Deploying this clean version on Sepolia and creating a project through it are still pending.
