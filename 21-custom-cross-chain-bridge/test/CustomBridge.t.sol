// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {BridgeToken} from "../src/BridgeToken.sol";
import {SourceBridge} from "../src/SourceBridge.sol";
import {DestinationBridge} from "../src/DestinationBridge.sol";

contract CustomBridgeTest is Test {
    BridgeToken internal sourceToken;
    BridgeToken internal destinationToken;
    SourceBridge internal sourceBridge;
    DestinationBridge internal destinationBridge;
    address internal user = makeAddr("user");
    address internal receiver = makeAddr("receiver");
    address internal relayer = makeAddr("relayer");

    function setUp() public {
        sourceToken = new BridgeToken();
        sourceBridge = new SourceBridge(address(sourceToken));
        sourceToken.setBridge(address(sourceBridge));
        sourceToken.mint(user, 100 ether);

        destinationToken = new BridgeToken();
        destinationBridge = new DestinationBridge(address(destinationToken), relayer);
        destinationToken.setBridge(address(destinationBridge));
    }

    function testBurnRelayMintAndReplayProtection() public {
        vm.prank(user);
        uint256 transferId = sourceBridge.bridgeTokens(receiver, 25 ether, 80002);
        assertEq(transferId, 1);
        assertEq(sourceToken.balanceOf(user), 75 ether);
        assertEq(sourceToken.totalSupply(), 75 ether);

        vm.prank(relayer);
        destinationBridge.completeTransfer(transferId, receiver, 25 ether);
        assertEq(destinationToken.balanceOf(receiver), 25 ether);
        assertTrue(destinationBridge.processedTransfers(transferId));

        vm.prank(relayer);
        vm.expectRevert(bytes("Already processed"));
        destinationBridge.completeTransfer(transferId, receiver, 25 ether);
    }

    function testOnlyRelayerCanComplete() public {
        vm.prank(user);
        vm.expectRevert(bytes("Only relayer"));
        destinationBridge.completeTransfer(2, receiver, 1 ether);
    }
}
