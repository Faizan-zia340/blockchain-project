# Assignment 8 — Foundry Development, Testing, and Deployment

**Status: Local Foundry proof complete. Testnet script tayyar hai.**

## Maqsad

Foundry ka poora flow dikhana hai: contract build karna, sahi aur revert wala test chalana, Anvil par deploy karna, Cast se state parhna aur deployment script testnet ke liye tayyar rakhna.

## Use case

Smart contract ko seedha testnet par dalne se pehle local par check karna chahiye. Foundry se ghalti pehle pakri jati hai, test dobara chal sakta hai aur deploy ka tareeqa bhi script mein save ho jata hai.

## Flow

- `forge build` contract compile karta hai.
- `forge test` sahi call aur revert wali call dono check karta hai.
- Anvil local blockchain chalata hai.
- `forge script` deployment script ko Anvil par broadcast karta hai.
- `cast call` deployed contract ki state parhta hai.
- Wahi script Sepolia RPC aur private key ke saath testnet par bhi chal sakti hai.

## Files

- `FoundryDemo.sol`, chhota demo contract.
- `FoundryDemo.t.sol`, success aur revert test.
- `DeployFoundryDemo.s.sol`, deployment script.

## Result

- Forge build pass hua.
- Foundry test 2 passed, 0 failed.
- Cast se `getNumber()` parha gaya aur result 10 aya.

## Testnet note
