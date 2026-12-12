// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {TransferWithAuthorizationToken} from "../src/TransferWithAuthorizationToken.sol";

contract TransferWithAuthorizationTokenTest is Test {
    TransferWithAuthorizationToken internal token;
    uint256 internal holderKey = 1;
    address internal holder;
    address internal recipient = makeAddr("recipient");
    address internal relayer = makeAddr("relayer");
    bytes32 internal nonce = keccak256("faizy-nonce-1");

    function setUp() public {
        token = new TransferWithAuthorizationToken();
        holder = vm.addr(holderKey);
        token.mint(holder, 10e6);
        vm.warp(1000);
    }

    function _sign(uint256 value, uint256 validAfter, uint256 validBefore)
        internal
        view
        returns (uint8 v, bytes32 r, bytes32 s)
    {
        bytes32 digest = token.getAuthorizationDigest(
            holder, recipient, value, validAfter, validBefore, nonce
        );
        return vm.sign(holderKey, digest);
    }

    function testRelayerSubmitsAndAuthorizationWorksOnce() public {
        (uint8 v, bytes32 r, bytes32 s) = _sign(1e6, 0, 2000);

        vm.prank(relayer);
        token.transferWithAuthorization(holder, recipient, 1e6, 0, 2000, nonce, v, r, s);

        assertEq(token.balanceOf(holder), 9e6);
        assertEq(token.balanceOf(recipient), 1e6);
        assertTrue(token.authorizationState(holder, nonce));

        vm.prank(relayer);
        vm.expectRevert(TransferWithAuthorizationToken.AuthorizationAlreadyUsed.selector);
        token.transferWithAuthorization(holder, recipient, 1e6, 0, 2000, nonce, v, r, s);
    }

    function testExpiredAuthorizationReverts() public {
        (uint8 v, bytes32 r, bytes32 s) = _sign(1e6, 0, 900);

        vm.prank(relayer);
        vm.expectRevert(TransferWithAuthorizationToken.AuthorizationExpired.selector);
        token.transferWithAuthorization(holder, recipient, 1e6, 0, 900, nonce, v, r, s);
    }

    function testChangedAmountReverts() public {
        (uint8 v, bytes32 r, bytes32 s) = _sign(1e6, 0, 2000);

        vm.prank(relayer);
        vm.expectRevert(TransferWithAuthorizationToken.InvalidSignature.selector);
        token.transferWithAuthorization(holder, recipient, 2e6, 0, 2000, nonce, v, r, s);
    }
}
