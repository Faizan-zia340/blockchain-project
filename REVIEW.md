# Review Sheet — Saari Assignments (1–17)

## 1 — Understanding Blockchain Fundamentals

- Status: DONE (theory)
- Blockchain basics: blocks, hashing, decentralization, consensus.

## 2 — Solidity Programming

- Status: DONE (code GitHub par hai)
- Files: LearnTypes.sol, IntegerTypes.sol, LearnEnum.sol

## 3 — Fund Me Contract

- Status: DONE, Sepolia par deploy + fund + withdraw kaam kar gaya
- Contract: 0xc2553fc62aeDa1159Aa7b1606B1Ca0111700C4Bb (Sepolia)
- Price feed: Chainlink ETH/USD 0x694AA1769357215DE4FAC081bf1f309aDC325306
- Result: Fund (0.01 ETH), Withdraw

## 4 — ERC Standards

- Status: ERC20 DONE; Kirdar issues baaki (v2 buyTokens bug, v3 dead, factory Sepolia deploy pending)
- Files: FaizyToken.sol, LearnERC20Only.sol, LearnERC20Ownable.sol, LearnOwnableOnly.sol, LearnPausableToken.sol, LearnERC721.sol, TokenToNFT.sol, KirdarFactory.sol
- Sepolia: FaizyToken 0x32Df11F06766d12ed14159EaC18159dA6b64DDb4, LearnERC721 0x70F55B336856e005B5d7827241c0F8C554e3e8be, TokenToNFT v2 0x884467C2fd07a392ba5BE3c224dd18300Dc0b961

## 5 — Foundry

- Status: DONE (setup)
- Foundry install, project setup, `forge build`, `forge test`.

## 6 — Lottery Contract

- Status: DONE, chaaro raffles fulfill ho gaye, sab OPEN hain
- Contracts (Sepolia):
  - ETH Raffle 1: 0x1dee05c688487B4aaBB0D469D448CEb3dE24C7f9 (entry 0.01 ETH)
  - ETH Raffle 2: 0x947841805b731De3cF73616581597a635dF79350 (entry 0.01 ETH)
  - USDC Raffle v1: 0xF30A52Ee91690bcEE861F26Bfd4ef43c8A99D74c (entry 3 USDC)
  - USDC Raffle v2: 0xb774ca39F65182bb79ba43ddD4D9c1D5482CaC4E (entry 3 USDC)
- VRF subscription: 0x79375454fd5edd09e053a57345f2ecc4752d146b5b9f02dace1c46b02ad172e0 (Chainlink VRF v2.5)
- Result: Chaaro mein winner Account 2, prize mil gaya, raffles dobara khelne ke liye tayyar hain.

## 7 — Multisignature Wallet

- Status: DONE, Foundry test 2/2 pass (2026-12-10)
- Files: SimpleMultiSigWallet.sol, TestToken.sol, SimpleMultiSigWallet.t.sol
- Wallet (Remix VM): 0xEf9f1ACE83dfbB8f559Da621f4aEA72C6EB10eBf (owners 3, threshold 2)
- TestToken (Remix VM): 0x688c0611a5691B7c1F09a694bf4ADfb456a58Cf7
- Result: ETH test, 0.5 ETH wallet se recipient ko gaya (2 owners ne confirm kiya). Token test, 50 TEST bilkul sahi gaye, Foundry test mein (Remix wali calldata ghalti ka fix: abi.encodeWithSignature se calldata banta hai, haath se nahi).

## 8 — EIP-191 (Signed Data Standard)

- Status: DONE, Foundry test 4/4 pass (2026-12-10)
- File: EIP191Verify.sol, EIP191Verify.t.sol
- Test: message "Hello Faizy", signer 0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266 (test account), verify() = true

## 9 — EIP-712 (Typed Structured Data Signing)

- Status: DONE, demo run ho gaya (2026-12-10, Anvil)
- Files: EIP712Verify.sol, eip712-demo.js
- Result: verify(sahi signature) = true, verify(ghalat content) = false, recoverSigner = from (0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266)

## 10 — EIP-3009 (Transfer With Authorization)

- Status: DONE (2026-11-26, Sepolia)
- Tx: 0x255e9ba11532d112f8f46d820fadec4ce52721cf40e104082b76af09994feac3
- Result: 1 USDC Account 2 se Account 1 ko gaya. Holder (Account 2) ne off-chain sign kiya, uski gas 0 lagi. Relayer (Account 1) ne submit kiya aur gas usne di.

## 11 — Low-Level Call

- Status: DONE, run ho gaya (2026-11-28), teeno tests pass
- Result (anvil): Receiver 0x5FbDB2315678afecb367f032d93F642f64180aa3, CallDemo 0xe7f1725E7734CE288F8367e1Bb143E90bb3F0512
- Tests: balance 0.1 ETH, number 42, message "Hello"

## 12 — Delegated Call

- Status: DONE, run ho gaya (2026-11-28), tests pass
- Result (anvil): Logic 0x5FC8d32690cc91D4c39d9d3abcBD16989F875707, Proxy 0x0165878A594ca255338adfa4d48449f69242Eb8F
- Tests: Proxy number 42, Logic number 0, Proxy message "Hello", Logic message khaali

## 13 — UUPS Proxy

- Status: DONE, run ho gaya (2026-11-28), tests pass
- Result (anvil): BoxV1 0x8A791620dd6260079BF849Dc5567aDC3F2FdC318, Proxy 0x610178dA211FEF7D417bC0e6FeD39F05609AD788, BoxV2 0xA51c1fc2f0D1a1b8494Ed1FE312d7C3a78Ed91C0
- Tests: initialize 42, setNumber 100, upgrade ke baad number 100, address wahi, increment ke baad 101

## 14 — Wrapped Ethereum

- Status: DONE, Sepolia deployed (2026-12-10)
- Files: WETH9.sol, WETH9.t.sol, deploy-weth.js
- Contract: 0x41a9DE0Acd58a09119B206ef3A2aBBF4ba9Cd98b (deployer Account 2)
- Deposit tx: 0xef251400eaaf3c2b7b8f324d4224d8ec786d09301c977df6238e0bb72a6bf5dc
- Result: 0.01 ETH deposit, 0.01 WETH balance; Foundry test 4/4 pass (deposit, withdraw, transfer, receive)

## 15 — Stablecoins by Patrick Collins

- Status: DONE, 50 tests pass (2026-12-07, Faizy ki machine par)
- Files: DSCEngine.sol, DecentralizedStableCoin.sol, libraries/OracleLib.sol
- Result: 50 tests pass, 0 fail, OracleLib 3, DSC token 4, DSCEngine 41, invariant 2 (fuzz, 4096 calls har aik)
- Design: 1 DSC = 1 dollar; $200 collateral (WETH/WBTC), $100 DSC mint; health factor 1 se neeche gaya to liquidation (10% bonus); price Chainlink se.

## 16 — Custom Stable Coin

- Status: DONE, Sepolia deployed (2026-12-11), test pass (2026-12-10, Faizy ki machine par)
- Files: DSCEngineV2.sol, DecentralizedStableCoin.sol, WETH9.sol, libraries/OracleLib.sol, DSCEngineV2.t.sol, deploy-dscv2.js
- Sepolia: DSC 0x8b9Beb0f7a6A9f705F8e3aA16FB284ec25A0060e, OracleLib 0xE095D7032e37b484d8BdA0843c17Dd2a0D18c777, implementation 0xCc93A470FeBe396c8A5e6fBcc0A30f9b7aA7b68b, proxy 0x0b1697Cd71C78A3Db87559B4646dF8fB47604cdC
- Result: 4 passed, 0 failed. Sepolia par 0.01 WETH deposit, 5 DSC mint, owner ko 0.000692610361190525 WETH fee, DSC balance 5.0, health factor 1.343
- Design: Patrick Lesson 12 wale DSCEngine par banaya, 2 cheezein custom — UUPS upgradeable (sirf owner upgrade kar sakta hai) aur har mint par $1 worth WETH fee owner ko; fee WETH collateral se kat-ti hai.

## 17 — Chainlink CCIP

- Status: NOT STARTED
