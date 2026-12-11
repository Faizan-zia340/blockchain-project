# Assignment 3 — Fund Me Contract

**Status: DONE, Foundry test pass. Sepolia par purana version deployed hai.**

## Maqsad

Crowdfunding contract banana hai. Log ETH bhejte hain, contract har address ki contribution record karta hai aur sirf owner funds withdraw kar sakta hai.

## Use case

Koi banda apne project ke liye paisay jama karna chahta hai. Log contract mein ETH bhejte hain. Rules code mein hain: minimum contribution se kam accept nahi hogi aur owner ke ilawa koi paisay nahi nikal sakta.

## Flow

- User `fund()` mein ETH bhejta hai.
- Chainlink ETH/USD price feed se check hota hai ke contribution kam se kam 5 dollar ki hai.
- Contract user ka address aur amount record kar leta hai.
- Owner `withdraw()` chalata hai to saara ETH owner ko mil jata hai aur records saaf ho jate hain.
- Owner ke ilawa koi withdraw kare to transaction revert ho jati hai.

## Files

- `FundMe.sol`, crowdfunding contract.
- `PriceConverter.sol`, ETH ko dollar mein badalne wali library.
- `FundMe.t.sol`, Foundry test. Test mein mock price feed use hota hai taake local test asal Chainlink feed par depend na kare.

## Test

Test mein contribution record hona, minimum se kam par revert hona, ghalat bande ka withdraw revert hona aur owner ka withdraw kaam karna check hota hai.

Result: 3 passed, 0 failed.

## Sepolia
