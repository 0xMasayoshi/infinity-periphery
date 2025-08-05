// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Script.sol";
import {Tochi, tochiLib} from "tochi/Tochi.sol";
import {BaseScript} from "./BaseScript.sol";
import {CLQuoter} from "../src/pool-cl/lens/CLQuoter.sol";

using tochiLib for Tochi;

/**
 * @dev DeployCLQuoterScript runs one transaction:
 *   1) deploy a new CLQuoter linked to an existing CLPoolManager
 *
 * Usage:
 *   CONFIG=$NETWORK PRIVATE_KEY=$PRIVATE_KEY forge script \
 *     script/03_DeployCLQuoter.s.sol:DeployCLQuoterScript \
 *     -vvv --rpc-url $RPC_URL --broadcast --slow --verify
 */
contract DeployCLQuoterScript is BaseScript {
    function run() public {
        uint256 deployerKey = vm.envUint("PRIVATE_KEY");
        address deployer = vm.addr(deployerKey);
        address poolManager = tochi.getAddress("clPoolManager");

        console.log("Deployer address:", deployer);
        console.log("CLPoolManager address:", poolManager);

        vm.startBroadcast(deployerKey);

        console.log("Deploying CLQuoter...");
        CLQuoter clQuoter = new CLQuoter(poolManager);
        console.log("CLQuoter deployed at:", address(clQuoter));

        vm.stopBroadcast();
    }
}
