# Assignment 2 — Solidity Programming

**Status: DONE, Foundry test pass**

## Maqsad

Aik chhota contract banana hai jo value store kare, user usay update kare aur change par event emit ho. Is se state parhne aur transaction bhejne ka farq samajh aata hai.

## Use case

Kisi app ki setting ya counter on-chain rakhna ho to contract value store karta hai. Jab value badalti hai to event se frontend ko pata chal jata hai ke naya data aa gaya hai.

## Flow

- Contract deploy hote waqt initial value milti hai.
- `getValue()` state parhta hai. Ye sirf read hai, is par gas nahi lagti aur blockchain ki state nahi badalti.
- `updateValue(newValue)` transaction hai. Ye state badalta hai, gas lagti hai aur `ValueUpdated` event emit hota hai.
- Event mein user, purani value aur nayi value hoti hai.

## Files

- `ValueStore.sol`, asal assignment contract.
- `ValueStore.t.sol`, Foundry test.
- `LearnTypes.sol`, `IntegerTypes.sol` aur `LearnEnum.sol`, Solidity basics ki practice files.

## Test

Test mein initial value check hoti hai, phir user value 10 se 42 karta hai aur event bhi check hota hai.

Result: 2 passed, 0 failed.
