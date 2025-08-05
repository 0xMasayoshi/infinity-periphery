// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Script.sol";
import {Tochi, tochiLib} from "tochi/Tochi.sol";
import {BaseScript} from "./BaseScript.sol";
import {ICLPoolManager} from "v4-core/src/pool-cl/interfaces/ICLPoolManager.sol";
import {TickLens} from "../src/pool-cl/lens/TickLens.sol";

using tochiLib for Tochi;

/**
 * @dev DeployCLTickLensScript runs one transaction:
 *   1) deploy a new TickLens linked to an existing CLPoolManager
 *
 * @notice Uses config key: clPoolManager
 *
 * Usage:
 *   CONFIG=$NETWORK PRIVATE_KEY=$PRIVATE_KEY forge script \
 *     script/06_DeployCLTickLens.s.sol:DeployCLTickLensScript \
 *     -vvv --rpc-url $RPC_URL --broadcast --slow --verify
 */
contract DeployCLTickLensScript is BaseScript {
    function run() public {
        uint256 deployerKey = vm.envUint("PRIVATE_KEY");
        address deployer = vm.addr(deployerKey);
        address poolManager = tochi.getAddress("clPoolManager");

        console.log("Deployer address:", deployer);
        console.log("CLPoolManager address:", poolManager);

        vm.startBroadcast(deployerKey);

        console.log("Deploying TickLens...");
        TickLens tickLens = new TickLens(ICLPoolManager(poolManager));
        console.log("TickLens deployed at:", address(tickLens));

        vm.stopBroadcast();
    }
}
