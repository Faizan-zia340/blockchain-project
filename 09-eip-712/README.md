# Assignment 9 — EIP-712 (Typed Structured Data Signing)

**Status: DONE, demo run ho gaya (2026-12-10)**

EIP-712: typed structured data sign karna. Sirf text nahi, aik struct (jaise Mail: from, to, content) sign hota hai. Domain (name, version, chainId, contract address) + struct hash se digest banta hai. Wallet mein user ko saaf dikhta hai ke wo kya sign kar raha hai.

## Files

- `EIP712Verify.sol`, OpenZeppelin EIP712 + ECDSA, `Mail` struct verify karta hai.
- `eip712-demo.js`, Anvil par deploy + sign + verify karta hai (ethers v6).

## Setup (aik dafa)

```
forge install OpenZeppelin/openzeppelin-contracts@v5.4.0
```

`remappings.txt` mein ye line ho:

```
@openzeppelin/contracts/=lib/openzeppelin-contracts/contracts/
```

## Run karna

1. `foundry-signing` mein `src/EIP712Verify.sol` copy karo, `script/eip712-demo.js` copy karo.
2. `forge build` chalao.
3. Alag terminal mein `anvil` chalao.
4. `node.exe script/eip712-demo.js` chalao.

## Run result (2026-12-10, Anvil)

- EIP712Verify deployed: 0x5FbDB2315678afecb367f032d93F642f64180aa3
- Test 1, verify(sahi signature): true
- Test 2, verify(ghalat content): false
- Test 3, recoverSigner: 0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266 (from wala address)

EIP-191 mein sirf aik text hash sign hota tha. EIP-712 mein domain + struct dono hash hote hain, is liye signature sirf is contract aur is chain par valid hoti hai (replay nahi ho sakti). Yehi standard USDC ke `transferWithAuthorization` (EIP-3009) mein use hota hai.

EIP-712 mein data typed hota hai. Har field ka naam aur type hota hai, is liye wallet mein saaf dikhta hai ke kya sign ho raha hai. Yehi standard EIP-3009 aur permit jaisi cheezon mein use hota hai.
