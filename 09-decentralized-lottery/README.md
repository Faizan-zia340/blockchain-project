# Assignment 9: Decentralized Lottery

This lottery collects a 3 USDC entry fee and uses Chainlink VRF to select the winner.

## What this contract does

- `enterRaffle()` records players who pay the entry fee.
- `checkUpkeep()` reports when the draw interval has passed.
- `performUpkeep()` requests randomness from Chainlink VRF.
- The VRF callback pays the prize and opens the next round.

## Use case

A raffle can collect entry fees, choose a winner with verifiable randomness, and pay the prize through contract rules.

## Flow

- Players enter with 3 USDC.
- The entry interval passes.
- Automation or another caller starts `performUpkeep()`.
- Chainlink VRF returns a random word.
- The contract selects and pays the winner, then opens the next round.

## Files

- `script/register-automation.js`: Chainlink Automation registration script.
- `src/Raffle.sol`: earlier ETH raffle contract.
- `src/USDCRaffle.sol`: USDC lottery contract.
- `test/USDCRaffle.t.sol`: Foundry tests with mock USDC and VRF.

## Run

```bash
forge test
node script/register-automation.js
```

The registration script reads `SEPOLIA_RPC_URL`, `PRIVATE_KEY`, and `RAFFLE_ADDRESS` from the local environment.

## Test result

- `testEnterDrawPayoutAndNextRound`: PASS.
- `testPerformUpkeepRevertsBeforeTime`: PASS.

Total: 2 passed, 0 failed.

## When does it revert

- Entering while the raffle is not open reverts.
- Entering with less than the entry fee reverts.
- Calling `performUpkeep()` before the interval or without players reverts.
- The draw reverts if the prize transfer fails.

## Sepolia stage

The USDC entry and Chainlink VRF parts have been completed on Sepolia, and completed draws returned the raffle to the open state. Chainlink Automation has now been registered for the raffle. A new 3 USDC entry was made after registration, the raffle remained open, and `checkUpkeep()` returned true. The Automation draw was delayed on the Chainlink side, so `performUpkeep()` was not called manually. The remaining proof is the Automation-started draw, followed by VRF fulfillment, prize payment, and reopening of the next round.
