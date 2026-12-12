# Assignment 12 — EIP-712 Typed Structured Data

**Status: DONE, Foundry test pass**

## Maqsad

Payment message sign karna hai jis mein recipient aur amount hon. Domain chain aur verifying contract ko identify kare aur signature on-chain verify ho.

## Use case

Wallet mein user ko saaf dikhna chahiye ke wo kis ko kitni payment approve kar raha hai. EIP-712 mein har field ka naam aur type hota hai, is liye blind hash sign nahi karna parta.

## Flow

- Payment struct mein recipient aur amount hai.
- Domain mein app ka naam, version, chain ID aur verifying contract address hai.
- Wallet domain aur payment struct ko mila kar typed data sign karta hai.
- Contract wahi digest bana kar signer recover karta hai.
- Amount ya recipient change ho jaye to signature verify nahi hoti.
- Domain ki wajah se signature doosri chain ya doosre contract par replay nahi hoti.

## Files

- `EIP712Verify.sol`, payment typed data verify karta hai.
- `EIP712Verify.t.sol`, Foundry test.
- `eip712-demo.js`, Anvil par deploy, sign aur verify demo.

## Test

Test mein sahi payment signature, changed amount par false aur changed recipient par false check hota hai.

Result: 3 passed, 0 failed.
