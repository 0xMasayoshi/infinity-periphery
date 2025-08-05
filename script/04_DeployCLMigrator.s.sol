// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Script.sol";
import {Tochi, tochiLib} from "tochi/Tochi.sol";
import {BaseScript} from "./BaseScript.sol";
import {IAllowanceTransfer} from "permit2/src/interfaces/IAllowanceTransfer.sol";
import {CLMigrator} from "../src/pool-cl/CLMigrator.sol";

using tochiLib for Tochi;

/**
 * @dev DeployCLMigratorScript runs one transaction:
 *   1) deploy a new CLMigrator with configured WETH, CLPositionManager, and Permit2
 *
 * @notice Uses config keys: weth, clPositionManager, permit2
 *
 * Usage:
 *   CONFIG=$NETWORK PRIVATE_KEY=$PRIVATE_KEY forge script \
 *     script/04_DeployCLMigrator.s.sol:DeployCLMigratorScript \
 *     -vvv --rpc-url $RPC_URL --broadcast --slow --verify
 */
contract DeployCLMigratorScript is BaseScript {
    function run() public {
        uint256 deployerKey = vm.envUint("PRIVATE_KEY");
        address deployer = vm.addr(deployerKey);
        address weth = tochi.getAddress("weth");
        address clPositionManager = tochi.getAddress("clPositionManager");
        IAllowanceTransfer permit2 = IAllowanceTransfer(tochi.getAddress("permit2"));

        console.log("Deployer address:", deployer);
        console.log("WETH address:", weth);
        console.log("CLPositionManager address:", clPositionManager);
        console.log("Permit2 address:", address(permit2));

        vm.startBroadcast(deployerKey);

        console.log("Deploying CLMigrator...");
        CLMigrator clMigrator = new CLMigrator(
            weth,
            clPositionManager,
            permit2
        );
        console.log("CLMigrator deployed at:", address(clMigrator));

        vm.stopBroadcast();
    }
}
