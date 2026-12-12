# Assignment 8: Foundry Development, Testing, and Deployment

This assignment shows the Foundry workflow from building and testing to scripted deployment and state reading.

## What this contract does

- `FoundryDemo` stores a number and rejects zero.
- Forge builds the contract and runs success and revert tests.
- The deployment script deploys the demo contract.
- Cast can read the deployed value from the chain.

## Use case

A contract can be checked locally before testnet deployment, with repeatable tests and a saved deployment method.

## Flow

- Run `forge build` to compile.
- Run `forge test` for the successful and reverting calls.
- Start Anvil for a local chain.
- Broadcast the deployment script.
- Read `getNumber()` with Cast.

## Files

- `script/DeployFoundryDemo.s.sol`: deployment script.
- `src/FoundryDemo.sol`: demo contract.
- `test/FoundryDemo.t.sol`: success and revert tests.

## Run

```bash
forge test
forge script script/DeployFoundryDemo.s.sol --rpc-url $SEPOLIA_RPC_URL --private-key $PRIVATE_KEY --broadcast
```

Set `SEPOLIA_RPC_URL` and `PRIVATE_KEY` in the local environment before broadcasting.

## Test result

- `testSuccessfulCall`: PASS.
- `testRevertingCall`: PASS.

Total: 2 passed, 0 failed.

Forge build passed, and Cast read `getNumber()` as 10 during the local deployment check.

## When does it revert

- Calling `setNumber(0)` reverts with `FoundryDemo__ZeroNotAllowed`.

## Pending stage

The deployment script is ready for Sepolia. Running this demo script on Sepolia is still pending. Earlier Sepolia deployments used separate scripts for other assignments.
