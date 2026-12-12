// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract CallDemo {
    function sendEth(address payable to) public payable returns (bool) {
        (bool success, ) = to.call{value: msg.value}("");
        require(success, "ETH send fail");
        return success;
    }

    function callSetNumber(address receiver, uint256 _number) public returns (bool) {
        bytes memory data = abi.encodeWithSignature("setNumber(uint256)", _number);
        (bool success, ) = receiver.call(data);
        require(success, "call fail");
        return success;
    }

    function callSetMessage(address receiver, string memory _message) public returns (bool) {
        bytes memory data = abi.encodeWithSignature("setMessage(string)", _message);
        (bool success, ) = receiver.call(data);
        require(success, "call fail");
        return success;
    }

    function callGetNumber(address receiver) public returns (bool success, uint256 value) {
        bytes memory data = abi.encodeWithSignature("getNumber()");
        bytes memory returnData;
        (success, returnData) = receiver.call(data);
        require(success, "call fail");
        value = abi.decode(returnData, (uint256));
    }

    function callFail(address receiver) public returns (bool success, bytes memory returnData) {
        bytes memory data = abi.encodeWithSignature("fail()");
        (success, returnData) = receiver.call(data);
    }
}
