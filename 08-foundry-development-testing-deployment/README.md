# Assignment 8: Foundry Development, Testing, and Deployment

## Purpose

This assignment shows the full Foundry workflow: build a contract, run successful and reverting tests, deploy to Anvil, read state with Cast, and prepare the deployment script for a testnet.

## Use Case

A contract should be checked locally before it is sent to a testnet. Foundry catches errors early, makes tests repeatable, and saves the deployment method in a script.

## Flow

- `forge build` compiles the contract.
- `forge test` checks a successful call and a reverting call.
- Anvil runs a local blockchain.
- `forge script` broadcasts the deployment script to Anvil.
- `cast call` reads state from the deployed contract.
- The same script can run on Sepolia with a Sepolia RPC URL and a local private key.

## Files

- `src/FoundryDemo.sol`: small demo contract.
- `test/FoundryDemo.t.sol`: success and revert tests.
- `script/DeployFoundryDemo.s.sol`: deployment script.

## Result

- Forge build passed.
- Foundry tests: 2 passed, 0 failed.
- Cast read `getNumber()` and returned 10.

## Testnet Stage

The deployment script is ready for Sepolia. Running this demo script on Sepolia is still pending. Earlier Sepolia deployments used separate scripts for other assignments.
