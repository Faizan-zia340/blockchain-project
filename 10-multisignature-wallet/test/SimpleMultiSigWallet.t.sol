// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import {SimpleMultiSigWallet} from "../src/SimpleMultiSigWallet.sol";
import {TestToken} from "../src/TestToken.sol";

// Multi-sig test: ETH aur token dono, 2-of-3 confirm se execute.
// Token wala hissa Remix wali ghalti ka fix hai — wahan haath se likha
// calldata 1 byte zyada tha, 50 TEST ki jagah 0.1953125 TEST gaya tha.
// Yahan calldata abi.encodeWithSignature se banta hai, haath se nahi.
contract SimpleMultiSigWalletTest is Test {
    SimpleMultiSigWallet wallet;
    TestToken token;

    address owner1 = makeAddr("owner1");
    address owner2 = makeAddr("owner2");
    address owner3 = makeAddr("owner3");
    address recipient = makeAddr("recipient");

    function setUp() public {
        token = new TestToken();
        token.mint(owner1, 1000 ether);

        address[] memory owners = new address[](3);
        owners[0] = owner1;
        owners[1] = owner2;
        owners[2] = owner3;
        wallet = new SimpleMultiSigWallet(owners, 2);

        vm.deal(address(wallet), 1 ether);
        vm.prank(owner1);
        token.transfer(address(wallet), 100 ether);
    }

    function testEthTransfer() public {
        vm.prank(owner1);
        wallet.submitTransaction(recipient, 0.5 ether, "");

        vm.prank(owner2);
        wallet.confirmTransaction(0);
        vm.prank(owner3);
        wallet.confirmTransaction(0);

        vm.prank(owner1);
        wallet.executeTransaction(0);

        assertEq(recipient.balance, 0.5 ether);
        assertEq(address(wallet).balance, 0.5 ether);
    }

    function testTokenTransfer50() public {
        bytes memory data = abi.encodeWithSignature(
            "transfer(address,uint256)",
            recipient,
            50 ether
        );

        vm.prank(owner1);
        wallet.submitTransaction(address(token), 0, data);

        vm.prank(owner2);
        wallet.confirmTransaction(0);
        vm.prank(owner3);
        wallet.confirmTransaction(0);

        vm.prank(owner1);
        wallet.executeTransaction(0);

        assertEq(token.balanceOf(recipient), 50 ether);
        assertEq(token.balanceOf(address(wallet)), 50 ether);
    }

    function testOneApprovalIsNotEnough() public {
        vm.prank(owner1);
        wallet.submitTransaction(recipient, 0.5 ether, "");

        vm.prank(owner2);
        wallet.confirmTransaction(0);

        vm.prank(owner1);
        vm.expectRevert();
        wallet.executeTransaction(0);
        assertEq(recipient.balance, 0);
    }

    function testSameOwnerCannotConfirmTwice() public {
        vm.prank(owner1);
        wallet.submitTransaction(recipient, 0.5 ether, "");

        vm.prank(owner2);
        wallet.confirmTransaction(0);
        vm.prank(owner2);
        vm.expectRevert();
        wallet.confirmTransaction(0);
    }

    function testExecuteOnlyOnce() public {
        vm.prank(owner1);
        wallet.submitTransaction(recipient, 0.5 ether, "");
        vm.prank(owner2);
        wallet.confirmTransaction(0);
        vm.prank(owner3);
        wallet.confirmTransaction(0);
        vm.prank(owner1);
        wallet.executeTransaction(0);

        vm.prank(owner1);
        vm.expectRevert();
        wallet.executeTransaction(0);
        assertEq(recipient.balance, 0.5 ether);
    }

    function testNonOwnerCannotSubmitOrConfirm() public {
        vm.prank(recipient);
        vm.expectRevert();
        wallet.submitTransaction(recipient, 0.5 ether, "");

        vm.prank(owner1);
        wallet.submitTransaction(recipient, 0.5 ether, "");
        vm.prank(recipient);
        vm.expectRevert();
        wallet.confirmTransaction(0);
    }
}
