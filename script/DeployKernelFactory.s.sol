// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {Script, console} from "forge-std/Script.sol";
import {KernelFactory} from "../src/KernelFactory.sol";

contract DeployKernelFactory is Script {
    function run() external {
        // Set this to your actual implementation address
        address implementation = vm.envAddress("IMPLEMENTATION_ADDRESS");

        vm.startBroadcast();

        KernelFactory factory = new KernelFactory(implementation);

        console.log("KernelFactory deployed at:", address(factory));
        console.log("Implementation set to:    ", factory.implementation());

        vm.stopBroadcast();
    }
}