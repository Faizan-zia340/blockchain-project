# Assignment 9 — Decentralized Lottery

**Status: USDC aur VRF wala hissa Sepolia par done hai. Chainlink Automation register karna baaki hai.**

## Maqsad

Lottery contract banana hai jahan entry fee test USDC mein ho, entry period ke baad draw start ho, Chainlink VRF winner choose kare, prize winner ko mile aur next round open ho jaye.

## Use case

Lottery mein sab se bara sawal ye hota hai ke winner fair tareeqe se choose hua ya nahi. Chainlink VRF random number deta hai jo contract ke owner ke control mein nahi hota. Chainlink Automation waqt poora hone par draw start kar sakta hai.

## Flow

- Player pehle USDC approve karta hai.
- `enterRaffle` entry fee player se contract mein leta hai.
- Entry period poora hone par `checkUpkeep` true hota hai.
- Automation `performUpkeep` chalata hai aur contract CALCULATING state mein chala jata hai.
- Chainlink VRF random word bhejta hai.
- Contract random word se winner choose karta hai.
- Winner ko contract ka saara USDC prize milta hai.
- Players list saaf ho jati hai, state OPEN ho jati hai aur next round shuru ho sakta hai.

## Files

- `USDCRaffle.sol`, USDC lottery contract. Ye Chainlink Automation interface bhi follow karta hai.
- `USDCRaffle.t.sol`, Foundry test.
- `Raffle.sol`, ETH wala version.
- `register-automation.js`, Sepolia par Automation upkeep register karne ki script.

## Test

Test mein player 3 USDC de kar enter karta hai, waqt se pehle upkeep false hota hai, waqt ke baad true hota hai, draw start hota hai, mock VRF winner deta hai, prize winner ko wapas milta hai aur next round open ho kar dobara entry bhi check hoti hai. Waqt se pehle `performUpkeep` revert bhi check hota hai.

Result: 2 passed, 0 failed.

## Sepolia

- Entry fee: 3 USDC

Dono USDC raffle Sepolia par fulfill ho chuke hain aur state OPEN par wapas aye thay.

## Baaki kaam
