# Assignment 6 — NFT Marketplace

**Status: Foundry test pass. Saaf version ka Sepolia deploy baaki hai.**

## Maqsad

Class wali minting marketplace banana hai. User 5 ERC-20 token approve karta hai, marketplace ko payment deta hai aur badlay mein naya NFT mint ho kar usay mil jata hai.

## Use case

Kirdar mein user character NFT khareedta hai. Payment pehle token mein hoti hai, phir marketplace NFT mint karke buyer ko de deta hai. Is tarah payment aur NFT delivery aik hi transaction mein ho jati hai.

## Flow

- Buyer marketplace ko 5 FAIZY ki approval deta hai.
- Buyer `buyNFT` chalata hai.
- Marketplace `transferFrom` se 5 FAIZY buyer se apne paas leta hai.
- Marketplace NFT contract se naya NFT buyer ke naam mint karwata hai.
- Test mein buyer ka token balance, marketplace ka token balance aur NFT ka owner check hota hai.
- Approval na ho to NFT buy revert ho jata hai.

## Files

- `TokenToNFT.sol`, marketplace contract.
- `FaizyToken.sol`, payment wala ERC-20 token.
- `LearnERC721.sol`, mint hone wala NFT.
- `TokenToNFT.t.sol`, Foundry test.

## Test

Test mein 5 FAIZY de kar NFT buy hota hai, payment marketplace tak jati hai aur NFT ka owner buyer banta hai. Bina approval buy revert hota hai. `buyTokens` ka rate bhi check hota hai: 0.001 ETH par 100 FAIZY milte hain.

Result: 3 passed, 0 failed.

## Sepolia note


Us purani deployment mein `buyTokens` ka decimals bug tha. Is folder wala code theek hai aur test se prove hai, lekin is saaf version ko Sepolia par dobara deploy karna abhi baaki hai.
