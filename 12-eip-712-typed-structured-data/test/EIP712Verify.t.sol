// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {EIP712Verify} from "../src/EIP712Verify.sol";

contract EIP712VerifyTest is Test {
    EIP712Verify internal verifier;
    address internal recipient = makeAddr("recipient");
    address internal otherRecipient = makeAddr("otherRecipient");

    function setUp() public {
        verifier = new EIP712Verify();
    }

    function testPaymentSignatureVerifies() public {
        uint256 privateKey = 1;
        address signer = vm.addr(privateKey);
        bytes32 digest = verifier.getMessageHash(recipient, 100 ether);
        (uint8 v, bytes32 r, bytes32 s) = vm.sign(privateKey, digest);

        assertEq(verifier.recoverSigner(recipient, 100 ether, v, r, s), signer);
        assertTrue(verifier.verify(signer, recipient, 100 ether, v, r, s));
    }

    function testChangedAmountDoesNotVerify() public {
        uint256 privateKey = 1;
        address signer = vm.addr(privateKey);
        bytes32 digest = verifier.getMessageHash(recipient, 100 ether);
        (uint8 v, bytes32 r, bytes32 s) = vm.sign(privateKey, digest);

        assertFalse(verifier.verify(signer, recipient, 101 ether, v, r, s));
    }

    function testChangedRecipientDoesNotVerify() public {
        uint256 privateKey = 1;
        address signer = vm.addr(privateKey);
        bytes32 digest = verifier.getMessageHash(recipient, 100 ether);
        (uint8 v, bytes32 r, bytes32 s) = vm.sign(privateKey, digest);

        assertFalse(verifier.verify(signer, otherRecipient, 100 ether, v, r, s));
    }
}
