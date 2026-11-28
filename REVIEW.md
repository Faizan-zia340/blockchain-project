# Review Sheet — Saari Assignments (1–13)

Bootcamp ki saari assignments ka aik jagah summary: status, addresses, result, aur har aik ki 2-line samajh.

## 1 — Blockchain Fundamentals

- **Status:** DONE (theory)
- **Kaam:** Blockchain basics — blocks, hashing, decentralization, consensus.
- **Samajh:** Blockchain aik aisi diary hai jo har computer par aik jaisi hoti hai, aur likha hua badla nahi ja sakta.

## 2 — Solidity Programming

- **Status:** DONE (code GitHub par hai)
- **Files:** LearnTypes.sol, IntegerTypes.sol, LearnEnum.sol
- **Samajh:** Solidity mein data types (uint, bool, address) aur enum seekhe — enum aik list hoti hai jisme sirf fixed options hote hain.

## 3 — FundMe

- **Status:** DONE — Sepolia par deploy + fund + withdraw kaam kar gaya
- **Contract:** 0xc2553fc62aeDa1159Aa7b1606B1Ca0111700C4Bb (Sepolia)
- **Price feed:** Chainlink ETH/USD 0x694AA1769357215DE4FAC081bf1f309aDC325306
- **Result:** Fund (0.01 ETH) ✅, Withdraw ✅
- **Samajh:** FundMe mein log ETH bhejte hain, Chainlink se dollar rate check hota hai ke kam se kam $5 hon, aur sirf owner paisa nikal sakta hai.

## 4 — ERC Standards (ERC20 + ERC721 + Kirdar)

- **Status:** DONE (code GitHub par hai)
- **Files:** FaizyToken.sol, LearnERC20Only.sol, LearnERC20Ownable.sol, LearnOwnableOnly.sol, LearnPausableToken.sol, LearnERC721.sol, TokenToNFT.sol, KirdarFactory.sol
- **Sepolia:** FaizyToken 0x32Df11F06766d12ed14159EaC18159dA6b64DDb4, LearnERC721 0x70F55B336856e005B5d7827241c0F8C554e3e8be, TokenToNFT v2 0x884467C2fd07a392ba5BE3c224dd18300Dc0b961
- **Samajh:** ERC20 token (paisa) aur ERC721 NFT (unique cheez) banaye. TokenToNFT mein 5 FAIZY de kar 1 NFT milta hai — Kirdar project isi par bana hai.

## 5 — Foundry

- **Status:** DONE (setup)
- **Kaam:** Foundry install, project setup, `forge build`, `forge test`.
- **Samajh:** Foundry Solidity likhne aur test karne ka tool hai — Remix ki jagah VS Code + terminal mein kaam hota hai.

## 6 — Lottery (Raffle)

- **Status:** DONE — chaaro raffles fulfill ho gaye, sab OPEN hain
- **Contracts (Sepolia):**
  - ETH Raffle 1: 0x1dee05c688487B4aaBB0D469D448CEb3dE24C7f9 (entry 0.01 ETH)
  - ETH Raffle 2: 0x947841805b731De3cF73616581597a635dF79350 (entry 0.01 ETH)
  - USDC Raffle v1: 0xF30A52Ee91690bcEE861F26Bfd4ef43c8A99D74c (entry 3 USDC)
  - USDC Raffle v2: 0xb774ca39F65182bb79ba43ddD4D9c1D5482CaC4E (entry 3 USDC)
- **VRF subscription:** 0x79375454fd5edd09e053a57345f2ecc4752d146b5b9f02dace1c46b02ad172e0 (Chainlink VRF v2.5)
- **Result:** Chaaro mein winner Account 2, prize mil gaya, raffles dobara khelne ke liye tayyar hain.
- **Samajh:** Lottery mein log fee de kar enter karte hain, Chainlink VRF random number deta hai, contract us se winner chunta hai aur prize bhej deta hai.

## 7 — Multisig Wallet

- **Status:** ETH test DONE, token test ka fix baaki hai
- **Files:** SimpleMultiSigWallet.sol, TestToken.sol
- **Wallet (Remix VM):** 0xEf9f1ACE83dfbB8f559Da621f4aEA72C6EB10eBf (owners 3, threshold 2)
- **TestToken (Remix VM):** 0x688c0611a5691B7c1F09a694bf4ADfb456a58Cf7
- **Result:** ETH test ✅ — 0.5 ETH wallet se recipient ko gaya (2 owners ne confirm kiya). Token test mein sirf 0.1953125 TEST gaya tha, 50 TEST ki jagah — calldata ghalat tha, tx #3 se theek karna baaki hai.
- **Samajh:** Multisig tijori hai jiske 3 malik hain, lekin paisa nikalne ke liye kam se kam 2 ki ijazat zaroori hai — aik akela kuch nahi kar sakta.

## 8 — EIP-191 (Personal Sign)

- **Status:** Demo ready, verify() confirm karna baaki hai
- **File:** EIP191Verify.sol
- **Test:** message "Hello Faizy", signer 0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266 (test account)
- **Samajh:** EIP-191 mein banda apne wallet se message par sign karta hai (bina gas ke), aur contract signature se check karta hai ke sign kisne kiya — jaise kisi kagaz par dastakhat check karna.

## 9 — EIP-712 (Typed Data Sign)

- **Status:** Demo ready, run karna baaki hai
- **Files:** EIP712Verify.sol, eip712-demo.js
- **Expected:** verify(sahi signature) = true, verify(ghalat) = false, recoverSigner = from
- **Samajh:** EIP-712 mein banda aik structured form (naam, address, message) par sign karta hai — wallet mein saaf dikhta hai ke kis cheez par sign ho raha hai, andha sign nahi hota.

## 10 — EIP-3009 (Gasless Transfer)

- **Status:** DONE (2026-11-26, Sepolia)
- **Tx:** 0x255e9ba11532d112f8f46d820fadec4ce52721cf40e104082b76af09994feac3
- **Result:** 1 USDC Account 2 se Account 1 ko gaya. Holder (Account 2) ne off-chain sign kiya — uski gas 0 lagi. Relayer (Account 1) ne submit kiya aur gas usne di.
- **Samajh:** EIP-3009 aik cheque jaisa hai — token wala cheque par sign kar deta hai, aur koi aur ja kar bank (contract) se paisa nikalwata hai. Sign karne wale ki gas nahi lagti.

## 11 — call()

- **Status:** DONE — run ho gaya (2026-11-28), teeno tests pass
- **Result (anvil):** Receiver 0x5FbDB2315678afecb367f032d93F642f64180aa3, CallDemo 0xe7f1725E7734CE288F8367e1Bb143E90bb3F0512
- **Tests:** balance 0.1 ETH ✅, number 42 ✅, message "Hello" ✅
- **Samajh:** call() se aik contract doosre contract ko bulata hai — ETH bhej sakta hai aur uske functions chala sakta hai. Doosre contract ka code chalta hai, uski storage badalti hai.

## 12 — delegatecall()

- **Status:** DONE — run ho gaya (2026-11-28), tests pass
- **Result (anvil):** Logic 0x5FC8d32690cc91D4c39d9d3abcBD16989F875707, Proxy 0x0165878A594ca255338adfa4d48449f69242Eb8F
- **Tests:** Proxy number 42 ✅, Logic number 0 ✅, Proxy message "Hello" ✅, Logic message khaali ✅
- **Samajh:** delegatecall mein doosre contract ka code chalta hai, lekin storage apni hoti hai — code udhaar, storage apni. Isi par proxy contracts bante hain.

## 13 — UUPS Proxy (Upgradeable)

- **Status:** DONE — run ho gaya (2026-11-28), tests pass
- **Result (anvil):** BoxV1 0x8A791620dd6260079BF849Dc5567aDC3F2FdC318, Proxy 0x610178dA211FEF7D417bC0e6FeD39F05609AD788, BoxV2 0xA51c1fc2f0D1a1b8494Ed1FE312d7C3a78Ed91C0
- **Tests:** initialize 42 ✅, setNumber 100 ✅, upgrade ke baad number 100 ✅, address wahi ✅, increment ke baad 101 ✅
- **Samajh:** UUPS mein user hamesha proxy se baat karta hai. Upgrade par sirf peeche wala code badalta hai — address aur data wahi rehte hain, aur naya function aa jata hai.
