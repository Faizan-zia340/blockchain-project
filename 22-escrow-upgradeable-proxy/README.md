# Escrow Smart Contract Using Upgradeable Proxy

Name: Muhammad Faizan

Student ID: 15646

## What this project does

This project is an escrow system for a buyer, a seller, and an arbitrator. The buyer creates a deal and deposits ETH into the contract. The seller accepts the deal. When the work is done, the buyer releases the funds to the seller. If there is a problem, the buyer or seller can raise a dispute and the arbitrator decides who receives the funds. The seller can also refund the buyer.

The contract uses the UUPS upgradeable proxy pattern from OpenZeppelin. Version 1 has the main escrow functions. Version 2 adds a version check and a helper that tells whether a deal is still active. The proxy address stays the same after upgrade and existing deals stay safe.

## Flow

The buyer creates the escrow with the seller address, arbitrator address, and amount. The buyer deposits the exact amount. The seller accepts the escrow. The buyer releases funds after the work is complete. If a dispute starts, the arbitrator resolves it by paying the seller or refunding the buyer.

## Files

• `src/EscrowV1.sol`: main escrow contract
• `src/EscrowV2.sol`: upgraded escrow contract
• `test/Escrow.t.sol`: Foundry tests
• `script/DeployEscrow.s.sol`: proxy deployment script
• `script/UpgradeEscrow.s.sol`: upgrade script

## Run tests

```bash
forge test
```

## Test result

• `testCreateDepositAcceptRelease`: PASS
• `testDisputeResolveRefundBuyer`: PASS
• `testDisputeResolveToSeller`: PASS
• `testOnlyBuyerCanRelease`: PASS
• `testSellerRefundBuyer`: PASS
• `testUpgradeV1ToV2KeepsDeal`: PASS

Total: 6 passed, 0 failed.

## Screenshots

![Create successful](screenshots/create-successful.png)

![Upgrade successful](screenshots/upgrade-successful.png)
