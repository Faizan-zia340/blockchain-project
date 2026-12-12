# Assignment 10: Multisignature Wallet

This wallet requires two distinct owner approvals before a transaction can execute.

## What this contract does

- Three owners are set when the wallet is deployed.
- An owner submits a proposed transaction.
- Owners confirm the proposal separately.
- Execution is allowed only after the required confirmations and only once.

## Use case

A team treasury can require shared approval before moving ETH or tokens.

## Flow

- An owner submits the recipient, value, and call data.
- A second owner confirms the transaction.
- Any owner executes it after the threshold is reached.
- The wallet marks it executed so it cannot run again.

## Files

- `src/SimpleMultiSigWallet.sol`: multisignature wallet.
- `src/TestToken.sol`: test ERC-20 token.
- `test/SimpleMultiSigWallet.t.sol`: Foundry tests.

## Run

```bash
forge test
```

## Test result

- `testEthTransfer`: PASS.
- `testTokenTransfer50`: PASS.
- `testOneApprovalIsNotEnough`: PASS.
- `testSameOwnerCannotConfirmTwice`: PASS.
- `testExecuteOnlyOnce`: PASS.
- `testNonOwnerCannotSubmitOrConfirm`: PASS.

Total: 6 passed, 0 failed.

## When does it revert

- Submission or confirmation by a non-owner reverts.
- The same owner cannot confirm twice.
- Execution with fewer than two confirmations reverts.
- Executing an already executed transaction reverts.
