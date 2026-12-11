// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {KirdarFactory, ProjectToken, ProjectNFT, ProjectShop} from "../src/KirdarFactory.sol";

contract KirdarFactoryTest is Test {
    KirdarFactory internal factory;
    address internal creator = makeAddr("creator");
    address internal buyer = makeAddr("buyer");

    function setUp() public {
        factory = new KirdarFactory();
    }

    function testCreateProjectRecordsAddressesForCreator() public {
        vm.prank(creator);
        (address tokenAddress, address nftAddress, address shopAddress) = factory.createProject(
            KirdarFactory.ProjectParams({
                tokenName: "Kirdar Token",
                tokenSymbol: "KIRDAR",
                tokenSupply: 1000,
                shopStock: 100,
                nftName: "Kirdar NFT",
                nftSymbol: "KNFT",
                nftPrice: 5
            })
        );

        assertEq(factory.getProjectCount(), 1);
        assertEq(factory.getCreatorProjectCount(creator), 1);

        KirdarFactory.Project memory project = factory.getCreatorProject(creator, 0);
        assertEq(project.creator, creator);
        assertEq(project.token, tokenAddress);
        assertEq(project.nft, nftAddress);
        assertEq(project.shop, shopAddress);

        ProjectToken token = ProjectToken(tokenAddress);
        assertEq(token.balanceOf(shopAddress), 100 ether);
        assertEq(token.balanceOf(creator), 900 ether);
        assertEq(token.owner(), creator);
        assertEq(ProjectShop(shopAddress).owner(), creator);
        assertEq(ProjectNFT(nftAddress).owner(), shopAddress);
    }

    function testCreatedShopCanSellNft() public {
        vm.prank(creator);
        (address tokenAddress, address nftAddress, address shopAddress) = factory.createProject(
            KirdarFactory.ProjectParams({
                tokenName: "Kirdar Token",
                tokenSymbol: "KIRDAR",
                tokenSupply: 1000,
                shopStock: 100,
                nftName: "Kirdar NFT",
                nftSymbol: "KNFT",
                nftPrice: 5
            })
        );

        ProjectToken token = ProjectToken(tokenAddress);
        vm.prank(creator);
        token.transfer(buyer, 20 ether);

        vm.prank(buyer);
        token.approve(shopAddress, 5 ether);
        vm.prank(buyer);
        ProjectShop(shopAddress).buyNFT();

        assertEq(token.balanceOf(buyer), 15 ether);
        assertEq(ProjectNFT(nftAddress).ownerOf(0), buyer);
    }
}
