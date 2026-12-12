# Assignment 7: Factory Contract

This factory creates an ERC-20 token, an NFT collection, and a marketplace in one transaction.

## What this contract does

- `createProject()` deploys the token, NFT collection, and shop together.
- The factory records each project under its creator.
- The shop receives token stock and ownership of the NFT collection.
- Creator lookup functions return the recorded project contracts.

## Use case

A creator can launch a complete token and NFT shop without deploying and wiring each contract manually.

## Flow

- A creator calls `createProject()` with the project settings.
- The factory deploys and connects the three contracts.
- The creator record stores the token, NFT, and shop.
- A buyer can use the created shop to purchase an NFT.

## Files

- `script/deploy-factory.js`: Sepolia deployment script.
- `src/FaizyToken.sol`: ERC-20 token.
- `src/KirdarFactory.sol`: project factory contract.
- `src/LearnERC721.sol`: ERC-721 NFT contract.
- `src/TokenToNFT.sol`: NFT marketplace contract.
- `test/KirdarFactory.t.sol`: Foundry tests.

## Run

```bash
forge test
node script/deploy-factory.js
```

The deployment script reads `SEPOLIA_RPC_URL` and `PRIVATE_KEY` from the local environment.

## Test result

- `testCreateProjectRecordsAddressesForCreator`: PASS.
- `testCreatedShopCanSellNft`: PASS.

Total: 2 passed, 0 failed.

## When does it revert

- Invalid token or NFT operations inside a created project revert under their own contract rules.
- A purchase through the shop reverts without enough token approval.

## Sepolia stage

The clean factory has been deployed on Sepolia and used to create a project in one transaction. The factory recorded one project for the creator. The created shop received 100,000 FAIZY stock, the creator retained 900,000 FAIZY, and the NFT collection ownership was transferred to the created shop.
