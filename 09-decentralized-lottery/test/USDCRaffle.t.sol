// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {USDCRaffle} from "../src/USDCRaffle.sol";
import {VRFV2PlusClient} from "@chainlink/contracts/src/v0.8/vrf/dev/libraries/VRFV2PlusClient.sol";

contract MockUSDC {
    mapping(address => uint256) public balanceOf;
    mapping(address => mapping(address => uint256)) public allowance;

    function mint(address to, uint256 amount) external {
        balanceOf[to] += amount;
    }

    function approve(address spender, uint256 amount) external returns (bool) {
        allowance[msg.sender][spender] = amount;
        return true;
    }

    function transfer(address to, uint256 amount) external returns (bool) {
        require(balanceOf[msg.sender] >= amount, "Low balance");
        balanceOf[msg.sender] -= amount;
        balanceOf[to] += amount;
        return true;
    }

    function transferFrom(address from, address to, uint256 amount) external returns (bool) {
        require(balanceOf[from] >= amount, "Low balance");
        require(allowance[from][msg.sender] >= amount, "Low allowance");
        allowance[from][msg.sender] -= amount;
        balanceOf[from] -= amount;
        balanceOf[to] += amount;
        return true;
    }
}

contract MockVRFCoordinator {
    uint256 public nextRequestId = 1;

    function requestRandomWords(VRFV2PlusClient.RandomWordsRequest memory) external returns (uint256) {
        return nextRequestId++;
    }
}

contract USDCRaffleTest is Test {
    uint256 internal constant ENTRY_FEE = 3e6;
    uint256 internal constant INTERVAL = 30;

    MockUSDC internal usdc;
    MockVRFCoordinator internal coordinator;
    USDCRaffle internal raffle;
    address internal player = makeAddr("player");

    function setUp() public {
        usdc = new MockUSDC();
        coordinator = new MockVRFCoordinator();
        raffle = new USDCRaffle(
            ENTRY_FEE,
            INTERVAL,
            address(coordinator),
            bytes32(uint256(1)),
            1,
            200000,
            address(usdc)
        );
        usdc.mint(player, 10e6);
    }

    function testEnterDrawPayoutAndNextRound() public {
        vm.prank(player);
        usdc.approve(address(raffle), ENTRY_FEE);
        vm.prank(player);
        raffle.enterRaffle();

        assertEq(usdc.balanceOf(player), 7e6);
        assertEq(usdc.balanceOf(address(raffle)), ENTRY_FEE);
        assertEq(raffle.getPlayer(0), player);

        (bool upkeepBeforeTime,) = raffle.checkUpkeep("");
        assertEq(upkeepBeforeTime, false);

        vm.warp(block.timestamp + INTERVAL + 1);
        (bool upkeepNeeded,) = raffle.checkUpkeep("");
        assertEq(upkeepNeeded, true);

        raffle.performUpkeep("");
        assertEq(uint256(raffle.getRaffleState()), 1);

        uint256[] memory randomWords = new uint256[](1);
        randomWords[0] = 123;
        vm.prank(address(coordinator));
        raffle.rawFulfillRandomWords(1, randomWords);

        assertEq(raffle.getRecentWinner(), player);
        assertEq(usdc.balanceOf(player), 10e6);
        assertEq(usdc.balanceOf(address(raffle)), 0);
        assertEq(uint256(raffle.getRaffleState()), 0);
        assertEq(raffle.getLengthOfPlayers(), 0);

        vm.prank(player);
        usdc.approve(address(raffle), ENTRY_FEE);
        vm.prank(player);
        raffle.enterRaffle();
        assertEq(raffle.getLengthOfPlayers(), 1);
    }

    function testPerformUpkeepRevertsBeforeTime() public {
        vm.prank(player);
        usdc.approve(address(raffle), ENTRY_FEE);
        vm.prank(player);
        raffle.enterRaffle();

        vm.expectRevert();
        raffle.performUpkeep("");
    }
}
