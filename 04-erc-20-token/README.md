# Assignment 4: ERC-20 Token

This assignment creates a fungible token and shows transfers plus limited spending through approval.

## What this contract does

- `FaizyToken` is an ERC-20 token with owner-controlled minting.
- `transfer()` sends tokens between wallets.
- `approve()` gives a spender a limited allowance.
- `transferFrom()` lets the spender move tokens only within that allowance.

## Use case

An application or game can use the token as internal currency while letting contracts spend only an approved amount.

## Flow

- The owner mints tokens.
- A holder transfers tokens to another wallet.
- The holder approves a spender for a limited amount.
- The spender calls `transferFrom()` within the allowance.

## Files

- `src/FaizyToken.sol`: ERC-20 token.
- `src/LearnERC20Only.sol`: ERC-20 practice contract.
- `src/LearnERC20Ownable.sol`: ownable ERC-20 practice contract.
- `test/FaizyToken.t.sol`: Foundry tests.

## Run

```bash
forge test
```

## Test result

- `testTransferBetweenWallets`: PASS.
- `testApproveAndTransferFromLimitedAmount`: PASS.
- `testTransferFromAboveAllowanceReverts`: PASS.
- `testOnlyOwnerCanMint`: PASS.

Total: 4 passed, 0 failed.

## When does it revert

- Spending above the approved allowance reverts.
- Minting by a non-owner reverts.
- Standard ERC-20 balance and allowance checks also revert invalid transfers.

## Sepolia stage

The token was deployed on Sepolia during the earlier project work. Deployment identifiers are not recorded in this README.
