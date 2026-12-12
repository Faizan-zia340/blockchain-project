# Assignment 20 — Chainlink CCIP Token Bridge

**Status: Contract aur Foundry test pass, real Sepolia se Amoy transfer LINK ki wajah se pending**

## Maqsad

Chainlink CCIP se test tokens aik chain se doosri chain bhejne hain. Source transaction ko CCIP message ID se trace karke destination balance check karna hai.

## Use case

User Ethereum Sepolia par CCIP-BnM rakhta hai aur Polygon Amoy par wahi token use karna chahta hai. CCIP source chain par token burn ya lock karta hai, message doosri chain bhejta hai aur destination par token mint ya release hota hai.

## Flow

- Sender contract destination chain allowlist check karta hai.
- Router se LINK fee quote hoti hai.
- User token aur LINK fee sender contract ko approve karta hai.
- Sender router ko token aur LINK approve karta hai.
- Router `ccipSend` chalata hai aur message ID deta hai.
- CCIP network message destination chain tak le jata hai.
- Destination wallet mein CCIP-BnM balance check hota hai.

## Network values

- Source: Ethereum Sepolia
- Destination: Polygon Amoy
- Amoy chain selector: `16281711391670634445`

## Files

- `CCIPTokenSender.sol`, CCIP router se token bhejne wala contract.
- `CCIPTokenSender.t.sol`, mock router ke saath Foundry test.
- `send-ccip.js`, Sepolia se Amoy real testnet transfer script.

## Test result

1. Fee quote value 0.01 LINK rakhi, quote 0.01 LINK aya, result PASS.
2. Token value 0.1 bheji, message ID mila, result PASS.
3. Receiver balance check kiya, value 0.1 token hui, result PASS.
4. User token balance check kiya, value 0.9 token rahi, result PASS.
5. User LINK balance check kiya, value 0.99 LINK rahi, result PASS.
6. Destination allowlist ke baghair send try kiya, transaction revert hui, result PASS.

Total: 2 passed, 0 failed.

## Real transfer stage
