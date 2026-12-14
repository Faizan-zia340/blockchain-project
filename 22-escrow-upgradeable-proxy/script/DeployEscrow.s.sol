// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script, console} from "forge-std/Script.sol";
import {ERC1967Proxy} from "@openzeppelin/contracts/proxy/ERC1967/ERC1967Proxy.sol";
import {EscrowV1} from "../src/EscrowV1.sol";

contract DeployEscrow is Script {
    function run() external returns (address proxy) {
        uint256 key = vm.envUint("PRIVATE_KEY");
        address deployer = vm.addr(key);
        vm.startBroadcast(key);
        EscrowV1 impl = new EscrowV1();
        bytes memory init = abi.encodeCall(EscrowV1.initialize, (deployer));
        proxy = address(new ERC1967Proxy(address(impl), init));
        vm.stopBroadcast();
        console.log("EscrowV1 implementation:", address(impl));
        console.log("Escrow proxy:", proxy);
        console.log("Deploy successful");
    }
}
