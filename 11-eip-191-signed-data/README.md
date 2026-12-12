# Assignment 11 — EIP-191 Signed Data

**Status: DONE, Foundry test pass**

## Maqsad

Plain text message wallet se sign karna hai aur contract mein signer recover karke verify karna hai. Aik word change ho jaye to signature expected signer se match nahi honi chahiye.

## Use case

Login ya ownership proof ke liye user message sign karta hai. Password bhejne ki zaroorat nahi hoti. Contract signature se signer ka address nikal kar check kar leta hai ke message asal wallet ne sign kiya tha.

## Flow

- Message plain text hai, jaise `Hello Faizy`.
- Wallet EIP-191 prefix ke saath message sign karta hai. Prefix mein message ki length bhi hoti hai.
- Contract wahi hash dobara banata hai.
- `ecrecover` signature se signer ka address nikalta hai.
- Recovered address expected signer se match kare to signature sahi hai.
- Message mein aik word change ho jaye to recovered address match nahi karta.

## Files

- `EIP191Verify.sol`, plain text aur message hash dono verify karta hai.
- `EIP191Verify.t.sol`, Foundry test.

## Test

Test mein purana message hash vector, plain text wallet signature, signer recovery aur changed word par verify false check hota hai.

Result: 6 passed, 0 failed.
