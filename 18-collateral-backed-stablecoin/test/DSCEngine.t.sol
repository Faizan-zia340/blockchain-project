// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {DSCEngine} from "../src/DSCEngine.sol";
import {DecentralizedStableCoin} from "../src/DecentralizedStableCoin.sol";

contract MockCollateral {
    mapping(address => uint256) public balanceOf;
    mapping(address => mapping(address => uint256)) public allowance;

    function mint(address to, uint256 amount) external { balanceOf[to] += amount; }
    function approve(address spender, uint256 amount) external returns (bool) {
        allowance[msg.sender][spender] = amount;
        return true;
    }
    function transfer(address to, uint256 amount) external returns (bool) {
        balanceOf[msg.sender] -= amount;
        balanceOf[to] += amount;
        return true;
    }
    function transferFrom(address from, address to, uint256 amount) external returns (bool) {
        allowance[from][msg.sender] -= amount;
        balanceOf[from] -= amount;
        balanceOf[to] += amount;
        return true;
    }
}

contract MockPriceFeed {
    int256 public price;
    constructor(int256 initialPrice) { price = initialPrice; }
    function setPrice(int256 newPrice) external { price = newPrice; }
    function latestRoundData() external view returns (uint80, int256, uint256, uint256, uint80) {
        return (1, price, block.timestamp, block.timestamp, 1);
    }
}

contract DSCEngineTest is Test {
    DSCEngine internal engine;
    DecentralizedStableCoin internal dsc;
    MockCollateral internal weth;
    MockPriceFeed internal feed;
    address internal user = makeAddr("user");
    address internal liquidator = makeAddr("liquidator");

    function setUp() public {
        weth = new MockCollateral();
        feed = new MockPriceFeed(2000e8);
        dsc = new DecentralizedStableCoin();
        address[] memory tokens = new address[](1);
        tokens[0] = address(weth);
        address[] memory feeds = new address[](1);
        feeds[0] = address(feed);
        engine = new DSCEngine(tokens, feeds, address(dsc));
        dsc.transferOwnership(address(engine));

        weth.mint(user, 10 ether);
        vm.prank(user);
        weth.approve(address(engine), 10 ether);
    }

    function testDepositValueAndMint() public {
        vm.prank(user);
        engine.depositCollateralAndMintDsc(address(weth), 1 ether, 100 ether);

        assertEq(engine.getUsdValue(address(weth), 1 ether), 2000 ether);
        assertEq(dsc.balanceOf(user), 100 ether);
        assertEq(engine.getHealthFactor(user), 10 ether);
    }

    function testPriceDropHealthFactorAndLiquidationPoint() public {
        vm.prank(user);
        engine.depositCollateralAndMintDsc(address(weth), 1 ether, 1000 ether);
        assertEq(engine.getHealthFactor(user), 1 ether);

        feed.setPrice(1000e8);
        assertEq(engine.getUsdValue(address(weth), 1 ether), 1000 ether);
        assertEq(engine.getHealthFactor(user), 0.5 ether);
        assertTrue(engine.getHealthFactor(user) < engine.getMinHealthFactor());
    }

    function testLiquidationAfterPriceDrop() public {
        vm.prank(user);
        engine.depositCollateralAndMintDsc(address(weth), 1 ether, 1000 ether);
        feed.setPrice(1500e8);
        assertEq(engine.getHealthFactor(user), 0.75 ether);

        weth.mint(liquidator, 2 ether);
        vm.startPrank(liquidator);
        weth.approve(address(engine), 2 ether);
        engine.depositCollateralAndMintDsc(address(weth), 2 ether, 500 ether);
        dsc.approve(address(engine), 100 ether);
        engine.liquidate(address(weth), user, 100 ether);
        vm.stopPrank();

        assertTrue(weth.balanceOf(liquidator) > 0);
        assertTrue(engine.getHealthFactor(user) > 0.75 ether);
    }
}
