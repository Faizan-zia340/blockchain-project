# Assignment 4 — ERC-20 Token

**Status: DONE, Foundry test pass**

## Maqsad

Fungible token banana hai. Fungible ka matlab hai ke har token aik jaisa hai, jaise 100 rupee ke note ki value har jagah 100 hi hoti hai.

## Use case

Kisi app ya game ke andar apni currency chalani ho to ERC-20 token use hota hai. User token bhej sakta hai, aur kisi contract ko limited amount kharch karne ki permission bhi de sakta hai.

## Flow

- Owner `mint` se token banata hai.
- User `transfer` se doosre wallet ko token bhejta hai.
- User `approve` se spender ko limited amount ki permission deta hai.
- Spender `transferFrom` se approved amount ke andar token bhejta hai.
- Approved amount se zyada kharch karne ki koshish revert ho jati hai.

## Files

- `FaizyToken.sol`, Faizy Token (FAIZY), OpenZeppelin ERC20 aur Ownable.
- `FaizyToken.t.sol`, Foundry test.
- `LearnERC20Only.sol` aur `LearnERC20Ownable.sol`, seekhne wali practice files.

## Test

Test mein do wallets ke darmiyan transfer, approve ke baad limited transferFrom, allowance se zyada par revert aur ghalat bande ka mint revert check hota hai.

Result: 4 passed, 0 failed.

## Sepolia
