// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract BridgeToken {
    string public name = "Faizy Bridge Token";
    string public symbol = "FBT";
    uint8 public decimals = 18;
    uint256 public totalSupply;
    address public owner;
    address public bridge;
    mapping(address => uint256) public balanceOf;
    mapping(address => mapping(address => uint256)) public allowance;

    event Transfer(address indexed from, address indexed to, uint256 amount);
    event Approval(address indexed owner, address indexed spender, uint256 amount);

    constructor() { owner = msg.sender; }

    function setBridge(address bridgeAddress) external {
        require(msg.sender == owner, "Only owner");
        bridge = bridgeAddress;
    }

    function mint(address to, uint256 amount) external {
        require(msg.sender == bridge || msg.sender == owner, "Only bridge");
        totalSupply += amount;
        balanceOf[to] += amount;
        emit Transfer(address(0), to, amount);
    }

    function burn(address from, uint256 amount) external {
        require(msg.sender == bridge, "Only bridge");
        balanceOf[from] -= amount;
        totalSupply -= amount;
        emit Transfer(from, address(0), amount);
    }

    function approve(address spender, uint256 amount) external returns (bool) {
        allowance[msg.sender][spender] = amount;
        emit Approval(msg.sender, spender, amount);
        return true;
    }

    function transfer(address to, uint256 amount) external returns (bool) {
        balanceOf[msg.sender] -= amount;
        balanceOf[to] += amount;
        emit Transfer(msg.sender, to, amount);
        return true;
    }

    function transferFrom(address from, address to, uint256 amount) external returns (bool) {
        allowance[from][msg.sender] -= amount;
        balanceOf[from] -= amount;
        balanceOf[to] += amount;
        emit Transfer(from, to, amount);
        return true;
    }
}
