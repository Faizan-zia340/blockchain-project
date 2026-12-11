// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {LearnERC721} from "../src/LearnERC721.sol";

contract LearnERC721Test is Test {
    LearnERC721 internal nft;
    address internal alice = makeAddr("alice");
    address internal bob = makeAddr("bob");

    function setUp() public {
        nft = new LearnERC721();
    }

    function testMintTwoDistinctNftsAndTransferOne() public {
        uint256 firstId = nft.mint(alice, "ipfs://kirdar/1");
        uint256 secondId = nft.mint(alice, "ipfs://kirdar/2");

        assertEq(firstId, 1);
        assertEq(secondId, 2);
        assertEq(nft.ownerOf(firstId), alice);
        assertEq(nft.ownerOf(secondId), alice);

        vm.prank(alice);
        nft.transferFrom(alice, bob, firstId);

        assertEq(nft.ownerOf(firstId), bob);
        assertEq(nft.ownerOf(secondId), alice);
        assertEq(nft.balanceOf(alice), 1);
        assertEq(nft.balanceOf(bob), 1);
    }

    function testOnlyOwnerCanMint() public {
        vm.prank(alice);
        vm.expectRevert();
        nft.mint(alice, "ipfs://kirdar/1");
    }

    function testUnauthorizedTransferReverts() public {
        uint256 tokenId = nft.mint(alice, "ipfs://kirdar/1");

        vm.prank(bob);
        vm.expectRevert();
        nft.transferFrom(alice, bob, tokenId);
    }
}
