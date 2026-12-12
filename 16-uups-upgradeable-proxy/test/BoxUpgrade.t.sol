// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {ERC1967Proxy} from "@openzeppelin/contracts/proxy/ERC1967/ERC1967Proxy.sol";
import {BoxV1} from "../src/BoxV1.sol";
import {BoxV2} from "../src/BoxV2.sol";

contract BoxUpgradeTest is Test {
    BoxV1 internal boxV1;
    BoxV2 internal boxV2;
    ERC1967Proxy internal proxy;
    address internal other = makeAddr("other");

    function setUp() public {
        boxV1 = new BoxV1();
        bytes memory initData = abi.encodeWithSignature("initialize(uint256)", 42);
        proxy = new ERC1967Proxy(address(boxV1), initData);
        boxV2 = new BoxV2();
    }

    function testUpgradePreservesAddressAndValueAndAddsFunction() public {
        BoxV1 box = BoxV1(address(proxy));
        assertEq(box.number(), 42);

        box.setNumber(100);
        address proxyAddress = address(proxy);
        box.upgradeToAndCall(address(boxV2), "");

        BoxV2 upgraded = BoxV2(proxyAddress);
        assertEq(address(upgraded), proxyAddress);
        assertEq(upgraded.number(), 100);

        upgraded.increment();
        assertEq(upgraded.number(), 101);
    }

    function testNonOwnerCannotUpgrade() public {
        BoxV1 box = BoxV1(address(proxy));
        vm.prank(other);
        vm.expectRevert();
        box.upgradeToAndCall(address(boxV2), "");
    }
}
