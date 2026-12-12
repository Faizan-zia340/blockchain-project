# Assignment 16 — UUPS Upgradeable Proxy

**Status: DONE, Foundry test pass**

## Maqsad

Counter ko UUPS proxy ke peeche deploy karna hai, proxy se value set karni hai, phir doosri implementation par upgrade karke naya function add karna hai. Proxy address aur purani value same rehni chahiye.

## Use case

Live contract mein bug fix ya naya feature add karna ho to user ko naya address nahi dena parta. Proxy address wahi rehta hai, peeche implementation badal jati hai aur data proxy mein safe rehta hai.

## Flow

- BoxV1 implementation deploy hoti hai.
- ERC1967 proxy BoxV1 ke saath banta hai aur initialize value 42 milti hai.
- User proxy se number 100 set karta hai.
- Owner proxy ko BoxV2 implementation par upgrade karta hai.
- Proxy address wahi rehta hai aur number bhi 100 rehta hai.
- BoxV2 ka naya `increment` function number 101 kar deta hai.
- Owner ke ilawa koi upgrade kare to revert hota hai.

## Files

- `BoxV1.sol`, pehli implementation.
- `BoxV2.sol`, doosri implementation jismein `increment` naya hai.
- `BoxUpgrade.t.sol`, Foundry test.
- `uups-demo.js`, Anvil demo.

## Test result

1. Initialize value 42 rakhi, proxy number 42 hua, result PASS.
2. Set value 100 rakhi, proxy number 100 hua, result PASS.
3. BoxV2 par upgrade kiya, proxy address same raha, result PASS.
4. Upgrade ke baad number check kiya, value 100 rahi, result PASS.
5. Naya `increment` chalaya, number 101 hua, result PASS.
6. Non-owner se upgrade try kiya, transaction revert hui, result PASS.

Total: 2 passed, 0 failed.
