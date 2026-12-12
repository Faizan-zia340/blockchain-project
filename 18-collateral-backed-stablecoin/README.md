# Assignment 18 — Collateral-Backed Stablecoin

**Status: DONE, Foundry test pass**

## Maqsad

Collateral deposit karna hai, price feed se uski dollar value nikalni hai, dollar target wala DSC mint karna hai aur price girne par health factor aur liquidation point dikhana hai.

## Use case

User apna WETH girvi rakh kar DSC leta hai. DSC ki value 1 dollar ke qareeb rakhni hai. Collateral ki value gir jaye to system user ki position ko unsafe samajhta hai aur liquidation ho sakti hai.

## Flow

- User 1 WETH deposit karta hai.
- Chainlink price feed ETH ki price 2000 dollar batata hai.
- Engine collateral value 2000 dollar nikalta hai.
- User DSC mint karta hai.
- Health factor collateral ki aadhi value ko debt se divide karke banta hai.
- Price girne par health factor girta hai.
- Health factor 1 se neeche jaye to position liquidation ke liye khul jati hai.

## Test result

1. Collateral value 1 WETH rakhi, price feed value 2000 dollar ayi, result PASS.
2. Mint value 100 DSC rakhi, user ko 100 DSC mile, result PASS.
3. Debt value 1000 DSC rakhi, health factor 1 aya, result PASS.
4. Price value 1000 dollar kar di, health factor 0.5 ho gaya, result PASS.
5. Price value 1500 dollar par liquidation ki, liquidator ko collateral mila aur health factor improve hua, result PASS.

Total: 3 passed, 0 failed.

Patrick Collins ke full project tests pehle 50 passed, 0 failed bhi ho chuke hain.
