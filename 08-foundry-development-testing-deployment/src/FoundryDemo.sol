// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract FoundryDemo {
    uint256 private s_number;

    error FoundryDemo__ZeroNotAllowed();

    event NumberUpdated(uint256 newNumber);

    constructor(uint256 initialNumber) {
        if (initialNumber == 0) revert FoundryDemo__ZeroNotAllowed();
        s_number = initialNumber;
    }

    function setNumber(uint256 newNumber) public {
        if (newNumber == 0) revert FoundryDemo__ZeroNotAllowed();
        s_number = newNumber;
        emit NumberUpdated(newNumber);
    }

    function getNumber() public view returns (uint256) {
        return s_number;
    }
}
