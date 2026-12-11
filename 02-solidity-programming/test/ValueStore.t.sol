// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {ValueStore} from "../src/ValueStore.sol";

contract ValueStoreTest is Test {
    ValueStore internal store;
    address internal user = makeAddr("user");

    event ValueUpdated(address indexed user, uint256 oldValue, uint256 newValue);

    function setUp() public {
        store = new ValueStore(10);
    }

    function testInitialValue() public view {
        assertEq(store.getValue(), 10);
    }

    function testUpdateValueEmitsEvent() public {
        vm.expectEmit(true, false, false, true);
        emit ValueUpdated(user, 10, 42);

        vm.prank(user);
        store.updateValue(42);

        assertEq(store.getValue(), 42);
    }
}
