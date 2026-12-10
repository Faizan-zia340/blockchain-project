# Assignment 14 — Wrapped Ethereum (WETH)

**Status: DONE, Sepolia deployed (2026-12-10, MetaMask Account 2)**

WETH: ETH ko ERC20 token mein wrap karna. ETH khud ERC20 nahi hai, is liye DeFi contracts (jo sirf ERC20 lete hain) mein use nahi ho sakta. WETH mein 1 ETH jama karo to 1 WETH milta hai, wapas nikalo to 1 ETH mil jata hai. Rate hamesha 1:1.

## Files

- `WETH9.sol`, standard Wrapped Ether contract (deposit, withdraw, transfer, approve, transferFrom)
- `WETH9.t.sol`, Foundry test — deposit, withdraw, transfer, receive (4/4 pass)

## Sepolia deploy (VS Code + MetaMask Account 2)

1. `foundry-signing` mein `src/WETH9.sol` aur `script/deploy-weth.js` copy karo.
2. `forge build` chalao.
3. `.env` mein `SEPOLIA_RPC_URL` aur `PRIVATE_KEY` (Account 2) hone chahiye. Private key MetaMask se export kar ke sirf `.env` mein dalo, chat mein kabhi nahi.
4. `node.exe script/deploy-weth.js` chalao — deploy karega, phir 0.01 ETH deposit kar ke WETH lega.

## Run result (Foundry, local)

- testDeposit: 1 ETH jama, balance 1 WETH
- testWithdraw: 0.4 ETH nikale, balance 0.6 WETH
- testTransfer: 0.25 WETH dusre address ko gaya
- testReceive: seedha ETH bhejne par bhi WETH mila

## Sepolia deploy result (2026-12-10)

- WETH9: 0x41a9DE0Acd58a09119B206ef3A2aBBF4ba9Cd98b
- Deployer: Account 2, 0xEd047aFAdEa547Ba3c78fE066840E55798E578f8
- Deposit tx: 0xef251400eaaf3c2b7b8f324d4224d8ec786d09301c977df6238e0bb72a6bf5dc
- WETH balance: 0.01 WETH

ETH seedha bhejo to bhi WETH milta hai, kyun ke receive() deposit() ko call karta hai. Total supply hamesha contract mein jama ETH ke barabar hoti hai.
