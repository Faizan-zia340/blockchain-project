# Assignment 14 — Low-Level Call

**Status: DONE, Foundry test pass**

## Maqsad

Contract A low-level `call()` se contract B ko call kare, success flag check kare, returned data parhe aur B ki storage inspect kare.

## Use case

Kabhi doosre contract ka function call karna hota hai ya ETH bhejna hota hai jahan normal interface available nahi hota. Low-level call mein success khud check karna parta hai, warna failed call chup chaap guzar sakti hai.

## Flow

- CallDemo `setNumber(42)` ka data bana kar Receiver ko call karta hai.
- Receiver ki storage mein number 42 ho jata hai.
- CallDemo `getNumber()` call karke returned data decode karta hai.
- Message aur ETH bhi low-level call se bheje jate hain.
- Receiver ka `fail()` function revert karta hai aur call success flag false deta hai.

## Files

- `Receiver.sol`, doosra contract jis ki storage badalti hai.
- `CallDemo.sol`, low-level call karne wala contract.
- `CallDemo.t.sol`, Foundry test.
- `call-demo.js`, Anvil demo.

## Test result

1. `setNumber` value 42 rakhi, Receiver number 42 hua, result PASS.
2. `getNumber` returned data value 42 ayi, result PASS.
3. Message value Hello rakhi, Receiver message Hello hua, result PASS.
4. ETH value 0.1 bheji, Receiver balance 0.1 ETH hua, result PASS.
5. `fail()` call ki, success flag false aya, result PASS.

Total: 3 passed, 0 failed.
