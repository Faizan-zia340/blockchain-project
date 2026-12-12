// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/WETH9.sol";

contract WETH9Test is Test {
    WETH9 weth;
    address user = makeAddr("user");
    address other = makeAddr("other");

    function setUp() public {
        weth = new WETH9();
        vm.deal(user, 10 ether);
    }

    function testDeposit() public {
        vm.prank(user);
        weth.deposit{value: 1 ether}();
        assertEq(weth.balanceOf(user), 1 ether);
        assertEq(weth.totalSupply(), 1 ether);
    }

    function testWithdraw() public {
        vm.prank(user);
        weth.deposit{value: 1 ether}();
        vm.prank(user);
        weth.withdraw(0.4 ether);
        assertEq(weth.balanceOf(user), 0.6 ether);
        assertEq(user.balance, 10 ether - 1 ether + 0.4 ether);
    }

    function testTransfer() public {
        vm.prank(user);
        weth.deposit{value: 1 ether}();
        vm.prank(user);
        weth.transfer(other, 0.25 ether);
        assertEq(weth.balanceOf(other), 0.25 ether);
        assertEq(weth.balanceOf(user), 0.75 ether);
    }

    function testReceive() public {
        vm.prank(user);
        (bool ok, ) = address(weth).call{value: 0.5 ether}("");
        assertTrue(ok);
        assertEq(weth.balanceOf(user), 0.5 ether);
    }
}
