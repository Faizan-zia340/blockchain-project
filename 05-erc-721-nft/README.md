# Assignment 5 — ERC-721 NFT

**Status: DONE, Foundry test pass**

## Maqsad

Do NFT mint karne hain jin ke token ID alag hon. Phir aik NFT doosre wallet ko transfer karke `ownerOf` se dono ke owner check karne hain.

## Use case

Har NFT unique cheez ko show karta hai, jaise character, ticket, certificate ya digital art. Har NFT ka apna token ID hota hai, is liye aik NFT doosre se alag pehchana jata hai.

## Flow

- Owner `mint` chalata hai aur har dafa naya token ID banta hai.
- `ownerOf(tokenId)` batata hai ke is NFT ka malik kaun hai.
- Malik `transferFrom` se NFT doosre wallet ko bhejta hai.
- Transfer ke baad purana owner us NFT ka malik nahi rehta.
- Bina permission koi aur NFT transfer kare to transaction revert ho jati hai.

## Files

- `LearnERC721.sol`, Kirdar NFT contract. Is mein mint, transfer, approve, pause aur freeze bhi hai.
- `LearnERC721.t.sol`, Foundry test.

## Test

Test mein token ID 1 aur 2 mint hote hain, token ID 1 doosre wallet ko transfer hota hai, dono ke owner check hote hain. Ghalat bande ka mint aur bina permission transfer bhi revert check hota hai.

Result: 3 passed, 0 failed.

## Sepolia
