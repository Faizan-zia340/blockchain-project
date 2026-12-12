# Assignment 17 — Wrapped Ethereum

**Status: DONE, Foundry test aur Sepolia deploy pass**

## Maqsad

ETH deposit karke utni hi WETH mint karni hai. Phir kuch WETH burn karke utni hi ETH wapas leni hai.

## Use case

ETH khud ERC-20 token nahi hai. Bohat se DeFi contracts sirf ERC-20 token lete hain. WETH ETH ko ERC-20 form mein le ata hai, rate hamesha 1 ETH barabar 1 WETH rehta hai.

## Flow

- User WETH contract mein ETH deposit karta hai.
- Contract user ko utni hi WETH de deta hai.
- User WETH transfer bhi kar sakta hai.
- Withdraw par WETH burn hoti hai aur ETH wapas milti hai.
- Seedha ETH bhejne par receive function deposit chala deta hai.

## Test result

1. Deposit value 1 ETH rakhi, WETH balance 1 hua, result PASS.
2. Withdraw value 0.4 ETH rakhi, WETH balance 0.6 raha, result PASS.
3. Transfer value 0.25 WETH rakhi, doosre user ko 0.25 WETH mili, result PASS.
4. Seedha ETH value 0.5 bheji, WETH balance 0.5 hua, result PASS.

Total: 4 passed, 0 failed.

## Sepolia result

Sepolia deploy ho chuka hai. Wallet address, contract address aur transaction hash yahan nahi likhe gaye.
