# Assignment 7 — Factory Contract

**Status: Foundry test pass. Sepolia deploy baaki hai.**

## Maqsad

Factory contract banana hai jo aik hi transaction mein naya ERC-20 token, NFT collection aur marketplace deploy kar de. Factory creator ke project ke addresses record bhi kare taake creator baad mein apna project dhoond sake.

## Use case

Har creator apna Kirdar jaisa project banana chahta hai. Factory usay har dafa teen contract alag alag deploy karne ki mehnat se bachata hai. Aik call mein token, NFT aur shop tayyar ho jate hain.

## Flow

- Creator factory ko token ka naam, symbol, supply, shop stock, NFT ka naam, symbol aur NFT price deta hai.
- Factory token, NFT aur marketplace deploy karta hai.
- Shop ko token stock milta hai, baaki token creator ko mil jate hain.
- NFT ki ownership marketplace ko milti hai taake shop NFT mint kar sake.
- Token aur marketplace ki ownership creator ko milti hai.
- Factory project ka creator, token, NFT aur shop address record kar leta hai.
- Creator `getCreatorProject` se apne project ke addresses dekh sakta hai.

## Files

- `KirdarFactory.sol`, factory aur uske andar ProjectToken, ProjectNFT aur ProjectShop.
- `KirdarFactory.t.sol`, Foundry test.

## Test

Test mein aik transaction se project banta hai, creator ke record mein teeno addresses check hote hain, shop stock aur creator balance check hota hai, ownership check hoti hai. Phir usi shop se NFT buy karke bhi check hota hai.

Result: 2 passed, 0 failed.

## Sepolia note

Factory ka purana VM test ho chuka tha. Is saaf version ko Sepolia par deploy karke creator project banana abhi baaki hai.
