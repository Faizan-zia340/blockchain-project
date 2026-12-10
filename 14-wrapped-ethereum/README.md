# Assignment 14 — Wrapped Ethereum (WETH)

**Status: Code ready, Sepolia deploy (MetaMask) baaki hai**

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

ETH seedha bhejo to bhi WETH milta hai, kyun ke receive() deposit() ko call karta hai. Total supply hamesha contract mein jama ETH ke barabar hoti hai.
