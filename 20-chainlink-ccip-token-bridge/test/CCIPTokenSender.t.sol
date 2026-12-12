// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {CCIPTokenSender, Client} from "../src/CCIPTokenSender.sol";

contract MockToken {
    mapping(address => uint256) public balanceOf;
    mapping(address => mapping(address => uint256)) public allowance;
    function mint(address to, uint256 amount) external { balanceOf[to] += amount; }
    function approve(address spender, uint256 amount) external returns (bool) { allowance[msg.sender][spender] = amount; return true; }
    function transfer(address to, uint256 amount) external returns (bool) { balanceOf[msg.sender] -= amount; balanceOf[to] += amount; return true; }
    function transferFrom(address from, address to, uint256 amount) external returns (bool) {
        allowance[from][msg.sender] -= amount;
        balanceOf[from] -= amount;
        balanceOf[to] += amount;
        return true;
    }
}

contract MockRouter {
    uint256 public fee = 0.01 ether;
    bytes32 public lastMessageId;
    address public lastReceiver;
    uint256 public lastAmount;

    function isChainSupported(uint64) external pure returns (bool) { return true; }
    function getFee(uint64, Client.EVM2AnyMessage memory) external view returns (uint256) { return fee; }
    function ccipSend(uint64, Client.EVM2AnyMessage memory message) external payable returns (bytes32) {
        lastReceiver = abi.decode(message.receiver, (address));
        lastAmount = message.tokenAmounts[0].amount;
        MockToken(message.tokenAmounts[0].token).transferFrom(msg.sender, lastReceiver, lastAmount);
        MockToken(message.feeToken).transferFrom(msg.sender, address(this), fee);
        lastMessageId = keccak256(abi.encode(lastReceiver, lastAmount, block.timestamp));
        return lastMessageId;
    }
}

contract CCIPTokenSenderTest is Test {
    uint64 internal constant AMOY_SELECTOR = 16281711391670634445;
    MockToken internal link;
    MockToken internal token;
    MockRouter internal router;
    CCIPTokenSender internal sender;
    address internal user = makeAddr("user");
    address internal receiver = makeAddr("receiver");

    function setUp() public {
        link = new MockToken();
        token = new MockToken();
        router = new MockRouter();
        sender = new CCIPTokenSender(address(router), address(link));
        sender.allowDestination(AMOY_SELECTOR, true);
        token.mint(user, 1 ether);
        link.mint(user, 1 ether);
        vm.startPrank(user);
        token.approve(address(sender), 1 ether);
        link.approve(address(sender), 1 ether);
        vm.stopPrank();
    }

    function testSendTokensReturnsMessageIdAndReceiverBalance() public {
        uint256 fee = sender.quoteFee(AMOY_SELECTOR, receiver, address(token), 0.1 ether);
        assertEq(fee, 0.01 ether);

        vm.prank(user);
        bytes32 messageId = sender.sendTokens(AMOY_SELECTOR, receiver, address(token), 0.1 ether);

        assertTrue(messageId != bytes32(0));
        assertEq(router.lastMessageId(), messageId);
        assertEq(token.balanceOf(receiver), 0.1 ether);
        assertEq(token.balanceOf(user), 0.9 ether);
        assertEq(link.balanceOf(user), 0.99 ether);
    }

    function testDestinationNotAllowedReverts() public {
        vm.prank(user);
        vm.expectRevert(bytes("Destination not allowed"));
        sender.sendTokens(123, receiver, address(token), 0.1 ether);
    }
}
