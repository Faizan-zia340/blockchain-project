// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {FaizyToken} from "../src/FaizyToken.sol";
import {LearnERC721} from "../src/LearnERC721.sol";
import {TokenToNFT} from "../src/TokenToNFT.sol";

contract TokenToNFTTest is Test {
    FaizyToken internal token;
    LearnERC721 internal nft;
    TokenToNFT internal marketplace;
    address internal buyer = makeAddr("buyer");

    function setUp() public {
        token = new FaizyToken();
        nft = new LearnERC721();
        marketplace = new TokenToNFT(address(token), address(nft));
        nft.transferOwnership(address(marketplace));
        token.mint(buyer, 20 ether);
        token.mint(address(marketplace), 100 ether);
    }

    function testBuyNftWithFiveTokens() public {
        vm.prank(buyer);
        token.approve(address(marketplace), 5 ether);

        vm.prank(buyer);
        marketplace.buyNFT("ipfs://kirdar/1");

        assertEq(token.balanceOf(buyer), 15 ether);
        assertEq(token.balanceOf(address(marketplace)), 105 ether);
        assertEq(nft.ownerOf(1), buyer);
    }

    function testBuyNftWithoutApprovalReverts() public {
        vm.prank(buyer);
        vm.expectRevert();
        marketplace.buyNFT("ipfs://kirdar/1");
    }

    function testBuyTokensRate() public {
        vm.deal(buyer, 1 ether);
        vm.prank(buyer);
        marketplace.buyTokens{value: 0.001 ether}();

        assertEq(token.balanceOf(buyer), 120 ether);
    }
}
