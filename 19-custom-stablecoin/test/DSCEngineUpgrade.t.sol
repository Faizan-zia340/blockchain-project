// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {ERC1967Proxy} from "@openzeppelin/contracts/proxy/ERC1967/ERC1967Proxy.sol";
import {MockV3Aggregator} from "@chainlink/contracts/src/v0.8/tests/MockV3Aggregator.sol";
import {DSCEngineV1} from "../src/DSCEngineV1.sol";
import {DSCEngineV2} from "../src/DSCEngineV2.sol";
import {DecentralizedStableCoin} from "../src/DecentralizedStableCoin.sol";
import {WETH9} from "../src/WETH9.sol";

contract DSCEngineUpgradeTest is Test {
    address internal owner = makeAddr("owner");
    address internal user = makeAddr("user");
    address internal treasury = makeAddr("treasury");
    WETH9 internal weth;
    DecentralizedStableCoin internal dsc;
    ERC1967Proxy internal proxy;

    function testV1FeeFreeThenUpgradeToV2TreasuryFee() public {
        vm.startPrank(owner);
        weth = new WETH9();
        MockV3Aggregator feed = new MockV3Aggregator(8, 2000e8);
        dsc = new DecentralizedStableCoin();
        DSCEngineV1 v1 = new DSCEngineV1();
        address[] memory tokens = new address[](1);
        tokens[0] = address(weth);
        address[] memory feeds = new address[](1);
        feeds[0] = address(feed);
        bytes memory initData = abi.encodeWithSelector(
            DSCEngineV1.initialize.selector, tokens, feeds, address(dsc), owner
        );
        proxy = new ERC1967Proxy(address(v1), initData);
        DSCEngineV1 engineV1 = DSCEngineV1(address(proxy));
        dsc.transferOwnership(address(proxy));
        vm.stopPrank();

        vm.deal(user, 2 ether);
        vm.startPrank(user);
        weth.deposit{value: 1 ether}();
        weth.approve(address(proxy), 1 ether);
        engineV1.depositCollateralAndMintDsc(address(weth), 1 ether, 100 ether);
        vm.stopPrank();

        assertEq(engineV1.getCollateralBalanceOfUser(user, address(weth)), 1 ether);
        assertEq(dsc.balanceOf(user), 100 ether);
        assertEq(weth.balanceOf(treasury), 0);

        DSCEngineV2 v2 = new DSCEngineV2();
        bytes memory upgradeData = abi.encodeWithSelector(DSCEngineV2.initializeV2.selector, treasury);
        vm.prank(owner);
        engineV1.upgradeToAndCall(address(v2), upgradeData);

        DSCEngineV2 engineV2 = DSCEngineV2(address(proxy));
        assertEq(address(engineV2), address(proxy));
        assertEq(engineV2.getCollateralBalanceOfUser(user, address(weth)), 1 ether);
        (uint256 debt,) = engineV2.getAccountInformation(user);
        assertEq(debt, 100 ether);
        assertEq(engineV2.getTreasury(), treasury);

        vm.prank(user);
        engineV2.mintDsc(10 ether);

        assertEq(weth.balanceOf(treasury), 0.0005 ether);
        assertEq(engineV2.getCollateralBalanceOfUser(user, address(weth)), 1 ether - 0.0005 ether);
        assertEq(dsc.balanceOf(user), 110 ether);
    }
}
