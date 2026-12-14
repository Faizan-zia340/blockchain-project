// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {EscrowV1} from "./EscrowV1.sol";

contract EscrowV2 is EscrowV1 {
    function version() external pure override returns (uint256) {
        return 2;
    }

    function isDealActive(uint256 dealId) external view returns (bool) {
        Status status = deals[dealId].status;
        return status == Status.Created || status == Status.Funded || status == Status.Accepted || status == Status.Disputed;
    }
}
