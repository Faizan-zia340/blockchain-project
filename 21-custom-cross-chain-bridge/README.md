# Assignment 21 — Custom Cross-Chain Bridge

**Status: Contract, relayer aur Foundry test pass, real do testnet deploy pending**

## Maqsad

Chainlink ke baghair apna bridge banana hai. Source chain par token burn hoga, authorized backend relayer confirmed transfer ko destination chain par le jayega aur wahan utni hi amount mint hogi. Har transfer ID sirf aik dafa process hogi.

## Use case

Aik project apna token do chains par chalana chahta hai. User source chain par token burn karta hai. Backend event sun kar destination chain par receiver ko utne token mint kar deta hai. Transfer ID replay rokta hai, taake aik burn par do dafa mint na ho.

## Flow

- User source bridge par receiver, amount aur destination chain ID deta hai.
- Source bridge naya transfer ID banata hai.
- Source token user ke balance se burn ho jata hai.
- `TransferInitiated` event nikalta hai.
- Backend relayer event sunta hai.
- Relayer destination bridge par `completeTransfer` chalata hai.
- Destination bridge transfer ID ko processed mark karta hai.
- Receiver ko utni hi amount mint ho jati hai.
- Wahi transfer ID dobara aye to transaction revert hoti hai.

## Files

- `BridgeToken.sol`, dono chains par use hone wala burn aur mint token.
- `SourceBridge.sol`, source chain par burn aur event.
- `DestinationBridge.sol`, relayer se mint aur replay protection.
- `CustomBridge.t.sol`, Foundry test.
- `relayer.js`, backend relayer jo source event sun kar destination mint karta hai.

## Test result

1. Source balance value 100 token rakhi, bridge value 25 token bheji, source balance 75 raha, result PASS.
2. Transfer ID value 1 aya, result PASS.
3. Relayer ne destination complete kiya, receiver balance 25 token hua, result PASS.
4. Transfer ID processed mark hua, result PASS.
5. Wahi transfer ID dobara complete try kiya, transaction revert hui, result PASS.
6. Relayer ke ilawa user ne complete try kiya, transaction revert hui, result PASS.

Total: 2 passed, 0 failed.

## Real deploy stage

Source aur destination testnet par token aur bridge deploy karke relayer chalana baaki hai. Destination chain par relayer wallet ko gas chahiye hogi.
