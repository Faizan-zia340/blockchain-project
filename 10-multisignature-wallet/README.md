# Assignment 10 — Multisignature Wallet

**Status: DONE, Foundry test pass**

## Maqsad

Teen owners wala wallet banana hai jahan payment tab execute ho jab do alag owners approval dein. Aik approval kaafi nahi honi chahiye aur payment sirf aik dafa execute honi chahiye.

## Use case

Team ya company ke funds aik bande ke control mein nahi hone chahiye. Multi-sig wallet mein paisa tab nikalta hai jab tay shuda owners agree kar dein. Is se aik account hack ho jaye to bhi akela paisa nahi nikal sakta.

## Flow

- Wallet teen owners aur threshold 2 ke saath banta hai.
- Aik owner transaction submit karta hai.
- Do alag owners transaction confirm karte hain.
- Sirf aik confirmation par execute revert hota hai.
- Do confirmations ke baad execute payment bhej deta hai.
- Wahi transaction dobara execute nahi hoti.
- Wahi owner do dafa confirm bhi nahi kar sakta.
- Owner ke ilawa koi submit ya confirm nahi kar sakta.

## Files

- `SimpleMultiSigWallet.sol`, multi-sig wallet.
- `TestToken.sol`, token payment test ke liye chhota ERC-20.
- `SimpleMultiSigWallet.t.sol`, Foundry test.

## Test

Test mein ETH payment, 50 TEST token payment, aik approval par execute revert, duplicate confirmation revert, execute sirf aik dafa aur non-owner ke submit aur confirm revert check hote hain.

Result: 6 passed, 0 failed.

## Purana Remix test


Wahan 0.5 ETH payment 2-of-3 confirmations se execute hui thi.
