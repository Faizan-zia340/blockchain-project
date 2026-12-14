// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {ERC1967Proxy} from "@openzeppelin/contracts/proxy/ERC1967/ERC1967Proxy.sol";
import {EscrowV1} from "../src/EscrowV1.sol";
import {EscrowV2} from "../src/EscrowV2.sol";

contract EscrowTest is Test {
    EscrowV1 escrow;
    address owner = makeAddr("owner");
    address buyer = makeAddr("buyer");
    address seller = makeAddr("seller");
    address arbitrator = makeAddr("arbitrator");

    function setUp() public {
        EscrowV1 impl = new EscrowV1();
        bytes memory init = abi.encodeCall(EscrowV1.initialize, (owner));
        escrow = EscrowV1(address(new ERC1967Proxy(address(impl), init)));
        vm.deal(buyer, 10 ether);
    }

    function _fundedDeal() internal returns (uint256 dealId) {
        vm.prank(buyer);
        dealId = escrow.createEscrow(seller, arbitrator, 1 ether);
        vm.prank(buyer);
        escrow.depositFunds{value: 1 ether}(dealId);
    }

    function testCreateDepositAcceptRelease() public {
        uint256 dealId = _fundedDeal();
        vm.prank(seller);
        escrow.acceptEscrow(dealId);
        uint256 before = seller.balance;
        vm.prank(buyer);
        escrow.releaseFunds(dealId);
        assertEq(seller.balance, before + 1 ether);
        assertEq(uint256(escrow.getDeal(dealId).status), uint256(EscrowV1.Status.Released));
    }

    function testDisputeResolveToSeller() public {
        uint256 dealId = _fundedDeal();
        vm.prank(buyer);
        escrow.raiseDispute(dealId);
        uint256 before = seller.balance;
        vm.prank(arbitrator);
        escrow.resolveDispute(dealId, true);
        assertEq(seller.balance, before + 1 ether);
    }

    function testDisputeResolveRefundBuyer() public {
        uint256 dealId = _fundedDeal();
        vm.prank(seller);
        escrow.raiseDispute(dealId);
        uint256 before = buyer.balance;
        vm.prank(arbitrator);
        escrow.resolveDispute(dealId, false);
        assertEq(buyer.balance, before + 1 ether);
        assertEq(uint256(escrow.getDeal(dealId).status), uint256(EscrowV1.Status.Refunded));
    }

    function testSellerRefundBuyer() public {
        uint256 dealId = _fundedDeal();
        uint256 before = buyer.balance;
        vm.prank(seller);
        escrow.refundBuyer(dealId);
        assertEq(buyer.balance, before + 1 ether);
    }

    function testOnlyBuyerCanRelease() public {
        uint256 dealId = _fundedDeal();
        vm.prank(seller);
        escrow.acceptEscrow(dealId);
        vm.prank(seller);
        vm.expectRevert(bytes("Only buyer"));
        escrow.releaseFunds(dealId);
    }

    function testUpgradeV1ToV2KeepsDeal() public {
        uint256 dealId = _fundedDeal();
        EscrowV2 implV2 = new EscrowV2();
        vm.prank(owner);
        escrow.upgradeToAndCall(address(implV2), "");
        EscrowV2 escrowV2 = EscrowV2(address(escrow));
        assertEq(escrowV2.version(), 2);
        assertTrue(escrowV2.isDealActive(dealId));
        assertEq(escrowV2.getDeal(dealId).amount, 1 ether);
        assertEq(address(escrowV2).balance, 1 ether);
    }
}
