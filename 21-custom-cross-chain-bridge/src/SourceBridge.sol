// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {BridgeToken} from "./BridgeToken.sol";

contract SourceBridge {
    BridgeToken public immutable token;
    uint256 public nextTransferId = 1;

    event TransferInitiated(uint256 indexed transferId, address indexed sender, address indexed receiver, uint256 amount, uint256 destinationChainId);

    constructor(address tokenAddress) { token = BridgeToken(tokenAddress); }

    function bridgeTokens(address receiver, uint256 amount, uint256 destinationChainId) external returns (uint256 transferId) {
        require(receiver != address(0), "Receiver zero");
        require(amount > 0, "Amount zero");
        transferId = nextTransferId++;
        token.burn(msg.sender, amount);
        emit TransferInitiated(transferId, msg.sender, receiver, amount, destinationChainId);
    }
}
