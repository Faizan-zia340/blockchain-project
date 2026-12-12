// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {FoundryDemo} from "../src/FoundryDemo.sol";

contract FoundryDemoTest is Test {
    FoundryDemo internal demo;

    function setUp() public {
        demo = new FoundryDemo(10);
    }

    function testSuccessfulCall() public {
        demo.setNumber(42);
        assertEq(demo.getNumber(), 42);
    }

    function testRevertingCall() public {
        vm.expectRevert(FoundryDemo.FoundryDemo__ZeroNotAllowed.selector);
        demo.setNumber(0);
        assertEq(demo.getNumber(), 10);
    }
}
