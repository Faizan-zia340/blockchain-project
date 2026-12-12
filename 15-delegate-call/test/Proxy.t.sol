// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {Logic} from "../src/Logic.sol";
import {Proxy} from "../src/Proxy.sol";

contract ProxyTest is Test {
    Logic internal logic;
    Proxy internal proxy;
    address internal user = makeAddr("user");

    function setUp() public {
        logic = new Logic();
        proxy = new Proxy(address(logic));
    }

    function testDelegateCallUsesProxyStorageAndOriginalSender() public {
        vm.prank(user);
        proxy.setNumber(42);

        assertEq(proxy.number(), 42);
        assertEq(logic.number(), 0);
        assertEq(proxy.lastSender(), user);
        assertEq(logic.lastSender(), address(0));
    }

    function testDelegateCallMessage() public {
        vm.prank(user);
        proxy.setMessage("Hello");

        assertEq(proxy.message(), "Hello");
        assertEq(logic.message(), "");
        assertEq(proxy.lastSender(), user);
    }
}
