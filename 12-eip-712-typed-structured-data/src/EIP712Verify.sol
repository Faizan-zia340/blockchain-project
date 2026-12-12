// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/utils/cryptography/EIP712.sol";
import "@openzeppelin/contracts/utils/cryptography/ECDSA.sol";

// EIP-712 — payment message typed structured data mein sign hota hai.
// Domain chain aur verifying contract ko identify karta hai.
contract EIP712Verify is EIP712 {
    constructor() EIP712("FaizyPayment", "1") {}

    struct Payment {
        address recipient;
        uint256 amount;
    }

    bytes32 private constant PAYMENT_TYPEHASH =
        keccak256("Payment(address recipient,uint256 amount)");

    function getMessageHash(address recipient, uint256 amount) public view returns (bytes32) {
        return _hashTypedDataV4(
            keccak256(abi.encode(PAYMENT_TYPEHASH, recipient, amount))
        );
    }

    function recoverSigner(
        address recipient,
        uint256 amount,
        uint8 v,
        bytes32 r,
        bytes32 s
    ) public view returns (address) {
        return ECDSA.recover(getMessageHash(recipient, amount), v, r, s);
    }

    function verify(
        address signer,
        address recipient,
        uint256 amount,
        uint8 v,
        bytes32 r,
        bytes32 s
    ) public view returns (bool) {
        return recoverSigner(recipient, amount, v, r, s) == signer;
    }
}
