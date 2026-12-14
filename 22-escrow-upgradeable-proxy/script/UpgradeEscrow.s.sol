// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script, console} from "forge-std/Script.sol";
import {EscrowV1} from "../src/EscrowV1.sol";
import {EscrowV2} from "../src/EscrowV2.sol";

contract UpgradeEscrow is Script {
    function run() external {
        uint256 key = vm.envUint("PRIVATE_KEY");
        address proxy = vm.envAddress("ESCROW_PROXY");
        vm.startBroadcast(key);
        EscrowV2 implV2 = new EscrowV2();
        EscrowV1(proxy).upgradeToAndCall(address(implV2), "");
        vm.stopBroadcast();
        console.log("EscrowV2 implementation:", address(implV2));
        console.log("Upgraded proxy:", proxy);
        console.log("Version:", EscrowV2(proxy).version());
        console.log("Upgrade successful");
    }
}
