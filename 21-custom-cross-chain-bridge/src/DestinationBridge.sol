// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {BridgeToken} from "./BridgeToken.sol";

contract DestinationBridge {
    BridgeToken public immutable token;
    address public immutable relayer;
    mapping(uint256 => bool) public processedTransfers;

    event TransferCompleted(uint256 indexed transferId, address indexed receiver, uint256 amount);

    constructor(address tokenAddress, address relayerAddress) {
        token = BridgeToken(tokenAddress);
        relayer = relayerAddress;
    }

    function completeTransfer(uint256 transferId, address receiver, uint256 amount) external {
        require(msg.sender == relayer, "Only relayer");
        require(!processedTransfers[transferId], "Already processed");
        require(receiver != address(0), "Receiver zero");
        require(amount > 0, "Amount zero");
        processedTransfers[transferId] = true;
        token.mint(receiver, amount);
        emit TransferCompleted(transferId, receiver, amount);
    }
}
