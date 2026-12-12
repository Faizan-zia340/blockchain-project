// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {EIP191Verify} from "../src/EIP191Verify.sol";

contract EIP191VerifyTest is Test {
    EIP191Verify verifier;
    bytes signature;

    bytes32 constant MESSAGE_HASH =
        0x7828bafb3bd214fee07cdfbc89ad59953c99f11e57ba73c138ec4bfda080c88a;
    bytes32 constant ETH_SIGNED_HASH =
        0x56675bcb485879a0fd45d27e22f47dc9ad1923261e3ab5615d4042d68252d3b6;
    address constant SIGNER = 0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266;

    function setUp() public {
        verifier = new EIP191Verify();
        signature = hex"6666a2085a74b64e03be7d266632c4c914c90c72189d4d4a8d7990bee44b39ba11bbf50fdeb401f2f6aa63d8a9cb77a3ad1d600bdf700a7198c35d6a2c6def881b";
    }

    function testMessageHash() public view {
        assertEq(verifier.getMessageHash("Hello Faizy"), MESSAGE_HASH);
    }

    function testEthSignedMessageHash() public view {
        assertEq(verifier.getEthSignedMessageHash(MESSAGE_HASH), ETH_SIGNED_HASH);
    }

    function testVerifyTrue() public view {
        assertTrue(verifier.verify(SIGNER, "Hello Faizy", signature));
    }

    function testRecoverSigner() public view {
        assertEq(verifier.recoverSigner(ETH_SIGNED_HASH, signature), SIGNER);
    }

    function testPlainTextWalletSignature() public {
        uint256 privateKey = 1;
        address signer = vm.addr(privateKey);
        bytes32 digest = verifier.getPlainTextHash("Hello Faizy");
        (uint8 v, bytes32 r, bytes32 sigS) = vm.sign(privateKey, digest);
        bytes memory plainSignature = abi.encodePacked(r, sigS, v);

        assertEq(verifier.recoverPlainTextSigner("Hello Faizy", plainSignature), signer);
        assertTrue(verifier.verifyPlainText(signer, "Hello Faizy", plainSignature));
    }

    function testChangedWordDoesNotVerify() public {
        uint256 privateKey = 1;
        address signer = vm.addr(privateKey);
        bytes32 digest = verifier.getPlainTextHash("Hello Faizy");
        (uint8 v, bytes32 r, bytes32 sigS) = vm.sign(privateKey, digest);
        bytes memory plainSignature = abi.encodePacked(r, sigS, v);

        assertFalse(verifier.verifyPlainText(signer, "Hello Faizan", plainSignature));
    }
}
