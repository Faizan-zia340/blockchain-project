# Assignment 13 — EIP-3009 Transfer With Authorization

**Status: DONE, Sepolia transfer aur Foundry replay test pass**

## Maqsad

Token holder recipient, amount, validity window aur unique nonce sign kare. Doosra wallet authorization submit karke gas de. Authorization sirf aik dafa use ho.

## Use case

User ke paas token hai lekin gas ke liye ETH nahi hai. Wo signed permission deta hai aur relayer transaction chain par submit kar deta hai. Isay gasless transfer kehte hain.

## Flow

- Holder from, to, value, validAfter, validBefore aur nonce sign karta hai.
- Relayer `transferWithAuthorization` submit karta hai aur gas deta hai.
- Contract time window, nonce, balance aur signature check karta hai.
- Sab sahi ho to token transfer ho jata hai aur nonce used mark ho jata hai.
- Wahi authorization dobara submit ho to revert ho jati hai.
- Expired authorization aur changed amount bhi revert hote hain.

## Files

- `TransferWithAuthorizationToken.sol`, EIP-3009 demo token.
- `TransferWithAuthorizationToken.t.sol`, Foundry test.
- `eip3009-transfer.js`, Sepolia USDC transfer script.

## Test

Foundry test mein relayer authorization submit karta hai, balances check hote hain, replay revert hota hai, expired authorization revert hoti hai aur changed amount revert hota hai.

Result: 3 passed, 0 failed.

## Sepolia

- Amount: 1 USDC
- Holder ne zero gas diya, relayer ne gas diya.
