# Assignment 16 — Custom Stable Coin (DSCEngine v2)

**Status: DONE, test pass hai**

Patrick Collins Lesson 12 (Foundry DeFi Stablecoin) wale DSCEngine par banaya hai, 2 cheezein custom hain: UUPS upgradeable aur $1 mint fee.

## Design

- Token: DecentralizedStableCoin (DSC), 1 DSC = 1 dollar, over-collateralized (WETH)
- Engine: DSCEngineV2, UUPS proxy se upgradeable, sirf owner upgrade kar sakta hai
- Mint fee: har mint par $1 worth WETH user ke jama collateral se kat kar owner ko jata hai (Chainlink ETH/USD price se)
- Fee WETH mein kat-ta hai, is liye mint ke liye WETH collateral chahiye
- Baaki sab Patrick wale design jaisa: health factor 1 se neeche gaya to liquidation (10% bonus)

## Files

- `DSCEngineV2.sol`, UUPS upgradeable engine + mint fee
- `DecentralizedStableCoin.sol`, DSC token (Patrick wali)
- `WETH9.sol`, collateral token (assignment 14 wala)
- `libraries/OracleLib.sol`, stale price check (3 hours timeout)
- `DSCEngineV2.t.sol`, Foundry test

## Run karna

1. `foundry-signing` mein `src/DSCEngineV2.sol`, `src/DecentralizedStableCoin.sol`, `src/WETH9.sol`, `src/libraries/OracleLib.sol` copy karo, `test/DSCEngineV2.t.sol` copy karo.
2. `forge test --match-contract DSCEngineV2Test` chalao.

## Expected result (mock price $2000/ETH, is liye $1 fee = 0.0005 ETH)

- testMintChargesFeeToOwner: 10 WETH jama, 100 DSC mint, owner ko 0.0005 WETH fee, user ko 100 DSC
- testHealthFactorOkAfterFee: fee ke baad bhi health factor 1 se upar
- testMintWithoutFeeCollateralReverts: bina WETH ke mint fail hota hai
- testOnlyOwnerCanUpgrade: sirf owner upgrade kar sakta hai

Test result (Faizy ki machine, 2026-12-10): 4 passed, 0 failed.

## Sepolia deploy (MetaMask Account 2)

1. `foundry-signing` mein `script/deploy-dscv2.js` copy karo, phir `forge build` chalao.
2. `node script/deploy-dscv2.js` chalao.
3. Script khud karta hai: DSC deploy, OracleLib deploy + link, engine implementation deploy, proxy deploy + initialize, DSC ownership proxy ko, 0.01 WETH deposit, 5 DSC mint.
4. WETH: assignment 14 wala `0x41a9DE0Acd58a09119B206ef3A2aBBF4ba9Cd98b`, feed: Sepolia ETH/USD `0x694AA1769357215DE4FAC081bf1f309aDC325306`.
5. Fee check: mint ke baad owner ke WETH mein $1 worth ETH barhta hai.

Mint par $1 fee is liye hai ke protocol ko kuch income ho, aur fee collateral se kat-ti hai to user ko alag se ETH bhejne ki zaroorat nahi.
