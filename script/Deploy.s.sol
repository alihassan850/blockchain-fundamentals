// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script, console2} from "forge-std/Script.sol";
import "../src/Assignment.sol";
contract Deploy is Script {
    function run() external {
        vm.startBroadcast();
        EthereumStateDemo d = new EthereumStateDemo();
        console2.log("Demo", address(d));
        vm.stopBroadcast();
    }
}
