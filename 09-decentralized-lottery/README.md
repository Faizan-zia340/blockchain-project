# Assignment 9: Decentralized Lottery

## Purpose

This assignment builds a lottery where the entry fee is paid in test USDC. After the entry period, Chainlink Automation should start the draw, Chainlink VRF should select the winner, the prize should be paid, and the next round should open.

## Use Case

The main fairness question in a lottery is whether the winner was selected honestly. Chainlink VRF provides randomness outside the contract owner's control. Chainlink Automation can start the draw when the entry period ends.

## Flow

- A player approves USDC spending.
- `enterRaffle` collects the entry fee into the contract.
- After the entry period, `checkUpkeep` returns true.
- Automation calls `performUpkeep`, and the contract enters the CALCULATING state.
- Chainlink VRF returns a random word.
- The contract selects a winner from the random word.
- The winner receives all USDC held by the contract.
- The player list is cleared, the state returns to OPEN, and the next round can begin.

## Files

- `src/USDCRaffle.sol`: USDC lottery contract that follows the Chainlink Automation interface.
- `test/USDCRaffle.t.sol`: Foundry tests.
- `src/Raffle.sol`: ETH version of the raffle.
- `script/register-automation.js`: script for registering the Automation upkeep on Sepolia.

## Test

The tests enter a player with 3 USDC, check that upkeep is false before the interval and true after it, start the draw, fulfill it with a mock VRF coordinator, pay the prize, reopen the round, and enter the next round. Calling `performUpkeep` too early also reverts.

Result: 2 passed, 0 failed.

## Sepolia Stage

- Entry fee: 3 USDC.
- The USDC and VRF parts have been completed on Sepolia, and completed draws returned the raffle to the OPEN state.
- Earlier draws were started manually with `performUpkeep`.

## Pending Stage

Chainlink Automation registration is still pending. After registration, a draw must be started by Automation without a manual `performUpkeep` call, followed by VRF fulfillment, prize payment, and reopening of the next round.
