// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Test} from "forge-std/Test.sol";
import {FundMe, FundMe__NotOwner} from "../src/FundMe.sol";

contract MockPriceFeed {
    function latestRoundData() external pure returns (uint80, int256, uint256, uint256, uint80) {
        return (1, 2000e8, 0, 0, 1);
    }
}

contract FundMeTest is Test {
    FundMe internal fundMe;
    address internal user = makeAddr("user");

    function setUp() public {
        MockPriceFeed feed = new MockPriceFeed();
        fundMe = new FundMe(address(feed));
        vm.deal(user, 1 ether);
    }

    function testFundRecordsContribution() public {
        vm.prank(user);
        fundMe.fund{value: 0.01 ether}();

        assertEq(fundMe.getAddressToAmountFunded(user), 0.01 ether);
        assertEq(fundMe.getFunder(0), user);
    }

    function testFundBelowMinimumReverts() public {
        vm.prank(user);
        vm.expectRevert();
        fundMe.fund{value: 0.001 ether}();
    }

    function testOnlyOwnerCanWithdraw() public {
        vm.prank(user);
        fundMe.fund{value: 0.01 ether}();

        vm.prank(user);
        vm.expectRevert(FundMe__NotOwner.selector);
        fundMe.withdraw();

        uint256 ownerBefore = address(this).balance;
        fundMe.withdraw();
        assertEq(address(this).balance, ownerBefore + 0.01 ether);
        assertEq(fundMe.getAddressToAmountFunded(user), 0);
    }

    receive() external payable {}
}
