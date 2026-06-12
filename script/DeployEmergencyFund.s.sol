// SPDX-License-Identifier: MIT
pragma solidity ^0.8.33;

import {Script} from "forge-std/Script.sol";
import {EmergencyFund} from "../src/EmergencyFund.sol";

contract DeployEmergencyFund is Script {
    function run() external {
        vm.startBroadcast();

        new EmergencyFund();

        vm.stopBroadcast();
    }
}