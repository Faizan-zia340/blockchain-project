// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {FaizyToken} from "../src/FaizyToken.sol";

contract FaizyTokenTest is Test {
    FaizyToken internal token;
    address internal alice = makeAddr("alice");
    address internal bob = makeAddr("bob");
    address internal spender = makeAddr("spender");

    function setUp() public {
        token = new FaizyToken();
        token.mint(alice, 100 ether);
    }

    function testTransferBetweenWallets() public {
        vm.prank(alice);
        token.transfer(bob, 25 ether);

        assertEq(token.balanceOf(alice), 75 ether);
        assertEq(token.balanceOf(bob), 25 ether);
    }

    function testApproveAndTransferFromLimitedAmount() public {
        vm.prank(alice);
        token.approve(spender, 10 ether);

        vm.prank(spender);
        token.transferFrom(alice, bob, 7 ether);

        assertEq(token.balanceOf(bob), 7 ether);
        assertEq(token.allowance(alice, spender), 3 ether);
    }

    function testTransferFromAboveAllowanceReverts() public {
        vm.prank(alice);
        token.approve(spender, 5 ether);

        vm.prank(spender);
        vm.expectRevert();
        token.transferFrom(alice, bob, 6 ether);
    }

    function testOnlyOwnerCanMint() public {
        vm.prank(alice);
        vm.expectRevert();
        token.mint(alice, 1 ether);
    }
}
