# Assignment 15 — Delegate Call

**Status: DONE, Foundry test pass**

## Maqsad

Contract A delegatecall se contract B ka code chalaye. Dono ka storage layout same ho. Stored values compare hon aur ye record ho ke delegated code ko `msg.sender` kaun nazar aya.

## Use case

Proxy contract implementation ka code chalata hai lekin data proxy ke paas rehta hai. Isi wajah se implementation badalne par bhi user ka data proxy mein safe rehta hai.

## Flow

- Proxy aur Logic dono mein number, message aur lastSender same order mein hain.
- User Proxy par `setNumber(42)` chalata hai.
- Code Logic ka chalta hai, lekin number Proxy ki storage mein likha jata hai.
- Logic ka apna number 0 rehta hai.
- Delegated code ko `msg.sender` asal user nazar ata hai, Proxy nahi.
- Message ke saath bhi wahi hota hai.

## Files

- `Logic.sol`, code wala contract.
- `Proxy.sol`, delegatecall karne wala contract.
- `Proxy.t.sol`, Foundry test.
- `delegatecall-demo.js`, Anvil demo.

## Test result

1. Proxy se number value 42 rakhi, Proxy number 42 hua, result PASS.
2. Logic number check kiya, value 0 rahi, result PASS.
3. Delegated code mein sender check kiya, asal user aya, result PASS.
4. Proxy se message value Hello rakhi, Proxy message Hello hua, result PASS.
5. Logic message check kiya, value khali rahi, result PASS.

Total: 2 passed, 0 failed.
