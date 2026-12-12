# Assignment 19 — Custom Stablecoin, Minting Fee and UUPS Upgrade

**Status: Foundry upgrade proof pass, purana V2 Sepolia par live hai**

## Maqsad

Pehle V1 mein fee ke baghair borrower position kholni hai. Phir UUPS se engine ko V2 par upgrade karke flat 1 dollar mint fee lagani hai. Fee treasury ko jayegi. Proxy address, collateral aur debt upgrade ke baad same rehne chahiye.

## Use case

Protocol pehle simple version launch karta hai. Baad mein revenue ke liye mint fee add karni ho to users ko naya contract address nahi dena parta. Proxy wahi rehta hai, peeche V2 aa jata hai aur purani positions safe rehti hain.

## Flow

- DSCEngineV1 proxy ke peeche deploy hota hai.
- User 1 WETH deposit karke 100 DSC mint karta hai.
- V1 mein koi mint fee nahi kat-ti aur treasury ko kuch nahi milta.
- Owner proxy ko DSCEngineV2 par upgrade karta hai aur treasury set karta hai.
- Proxy address same rehta hai.
- User ka collateral 1 WETH aur debt 100 DSC same rehta hai.
- User dobara 10 DSC mint karta hai.
- ETH price 2000 dollar hai, is liye 1 dollar fee 0.0005 WETH banti hai.
- Fee user ke collateral se kat kar treasury ko jati hai.

## Test result

1. V1 mein collateral value 1 WETH aur mint value 100 DSC rakhi, collateral pura 1 WETH raha, result PASS.
2. V1 mein treasury balance check kiya, value 0 rahi, result PASS.
3. V2 par upgrade kiya, proxy address same raha, result PASS.
4. Upgrade ke baad collateral value 1 WETH aur debt value 100 DSC same rahe, result PASS.
5. V2 mein mint value 10 DSC rakhi, treasury ko 0.0005 WETH fee mili, result PASS.
6. Fee ke baad collateral value 0.9995 WETH aur DSC balance 110 hua, result PASS.
7. V2 direct test mein treasury fee, health factor, fee collateral na hone par revert aur non-owner upgrade revert check hue, result PASS.

Total: 5 passed, 0 failed.

## Sepolia note

Purana V2 Sepolia par pehle se live hai, lekin wo seedha V2 deploy hua tha aur fee owner ko jati thi. PDF wala exact V1 se V2 aur treasury proof ab Foundry test mein pass hai. Sepolia par naya V1 se V2 sequence chalana ho to naya proxy deploy karna hoga.
