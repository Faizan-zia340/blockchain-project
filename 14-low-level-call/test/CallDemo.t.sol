// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {Receiver} from "../src/Receiver.sol";
import {CallDemo} from "../src/CallDemo.sol";

contract CallDemoTest is Test {
    Receiver internal receiver;
    CallDemo internal callDemo;

    function setUp() public {
        receiver = new Receiver();
        callDemo = new CallDemo();
    }

    function testCallSetNumberAndReadReturnData() public {
        bool success = callDemo.callSetNumber(address(receiver), 42);
        assertTrue(success);
        assertEq(receiver.number(), 42);

        (bool readSuccess, uint256 value) = callDemo.callGetNumber(address(receiver));
        assertTrue(readSuccess);
        assertEq(value, 42);
    }

    function testCallSetMessageAndSendEth() public {
        bool success = callDemo.callSetMessage(address(receiver), "Hello");
        assertTrue(success);
        assertEq(receiver.message(), "Hello");

        vm.deal(address(this), 1 ether);
        bool sent = callDemo.sendEth{value: 0.1 ether}(payable(address(receiver)));
        assertTrue(sent);
        assertEq(address(receiver).balance, 0.1 ether);
    }

    function testCallFailureReturnsFalse() public {
        (bool success, bytes memory returnData) = callDemo.callFail(address(receiver));
        assertFalse(success);
        assertTrue(returnData.length > 0);
    }
}
