// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ValueStore {
    uint256 private s_value;

    event ValueUpdated(address indexed user, uint256 oldValue, uint256 newValue);

    constructor(uint256 initialValue) {
        s_value = initialValue;
    }

    function updateValue(uint256 newValue) public {
        uint256 oldValue = s_value;
        s_value = newValue;
        emit ValueUpdated(msg.sender, oldValue, newValue);
    }

    function getValue() public view returns (uint256) {
        return s_value;
    }
}
