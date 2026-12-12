// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/DSCEngineV2.sol";
import "../src/DecentralizedStableCoin.sol";
import "../src/WETH9.sol";
import { MockV3Aggregator } from "@chainlink/contracts/src/v0.8/tests/MockV3Aggregator.sol";
import { ERC1967Proxy } from "@openzeppelin/contracts/proxy/ERC1967/ERC1967Proxy.sol";

contract DSCEngineV2Test is Test {
    DSCEngineV2 engine;
    DecentralizedStableCoin dsc;
    WETH9 weth;
    MockV3Aggregator feed;
    address owner = makeAddr("owner");
    address user = makeAddr("user");
    address treasury = makeAddr("treasury");

    uint8 constant FEED_DECIMALS = 8;
    int256 constant ETH_PRICE = 2000e8; // $2000 per ETH, is liye $1 fee = 0.0005 ETH

    function setUp() public {
        vm.startPrank(owner);
        weth = new WETH9();
        feed = new MockV3Aggregator(FEED_DECIMALS, ETH_PRICE);
        dsc = new DecentralizedStableCoin();
        DSCEngineV2 impl = new DSCEngineV2();
        address[] memory tokens = new address[](1);
        tokens[0] = address(weth);
        address[] memory feeds = new address[](1);
        feeds[0] = address(feed);
        bytes memory initData = abi.encodeWithSelector(
            DSCEngineV2.initialize.selector, tokens, feeds, address(dsc), owner
        );
        ERC1967Proxy proxy = new ERC1967Proxy(address(impl), initData);
        engine = DSCEngineV2(address(proxy));
        dsc.transferOwnership(address(engine));
        engine.initializeV2(treasury);
        vm.stopPrank();

        vm.deal(user, 20 ether);
        vm.prank(user);
        weth.deposit{value: 10 ether}();
        vm.prank(user);
        weth.approve(address(engine), 10 ether);
    }

    function testMintChargesFeeToTreasury() public {
        uint256 treasuryBalBefore = weth.balanceOf(treasury);
        vm.prank(user);
        engine.depositCollateralAndMintDsc(address(weth), 10 ether, 100 ether);
        assertEq(weth.balanceOf(treasury) - treasuryBalBefore, 0.0005 ether);
        assertEq(dsc.balanceOf(user), 100 ether);
        assertEq(engine.getCollateralBalanceOfUser(user, address(weth)), 10 ether - 0.0005 ether);
    }

    function testHealthFactorOkAfterFee() public {
        vm.prank(user);
        engine.depositCollateralAndMintDsc(address(weth), 10 ether, 100 ether);
        assertGt(engine.getHealthFactor(user), 1e18);
    }

    function testMintWithoutFeeCollateralReverts() public {
        address poor = makeAddr("poor");
        vm.prank(poor);
        vm.expectRevert(DSCEngineV2.DSCEngine__InsufficientCollateralForFee.selector);
        engine.mintDsc(10 ether);
    }

    function testOnlyOwnerCanUpgrade() public {
        DSCEngineV2 impl2 = new DSCEngineV2();
        vm.prank(user);
        vm.expectRevert();
        engine.upgradeToAndCall(address(impl2), "");
    }
}
