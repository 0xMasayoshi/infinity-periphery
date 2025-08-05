// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {Tochi, tochiLib} from "tochi/Tochi.sol";
import "forge-std/Script.sol";
import {BaseScript} from "./BaseScript.sol";
import {ICLQuoter} from "../src/pool-cl/interfaces/ICLQuoter.sol";
import {MixedQuoter} from "../src/MixedQuoter.sol";

using tochiLib for Tochi;

/**
 * @dev DeployMixedQuoterScript runs one transaction:
 *   1) deploy a new MixedQuoter linked to Uniswap V3 factory, V2 factory, WETH, and CLQuoter
 *
 * @notice Uses config keys: factoryV3, factoryV2, weth, clQuoter
 *
 * Usage:
 *   CONFIG=$NETWORK PRIVATE_KEY=$PRIVATE_KEY forge script \
 *     script/05_DeployMixedQuoter.s.sol:DeployMixedQuoterScript \
 *     -vvv --rpc-url $RPC_URL --broadcast --slow --verify
 */
contract DeployMixedQuoterScript is BaseScript {
    function run() public {
        uint256 deployerKey = vm.envUint("PRIVATE_KEY");
        address deployer = vm.addr(deployerKey);
        address factoryV3 = tochi.getAddress("owner");("factoryV3");
        address factoryV2 = tochi.getAddress("owner");("factoryV2");
        address weth = tochi.getAddress("owner");("weth");
        address clQuoter = tochi.getAddress("owner");("clQuoter");

        console.log("Deployer address:", deployer);
        console.log("FactoryV3 address:", factoryV3);
        console.log("FactoryV2 address:", factoryV2);
        console.log("WETH address:", weth);
        console.log("CLQuoter address:", clQuoter);

        vm.startBroadcast(deployerKey);

        console.log("Deploying MixedQuoter...");
        MixedQuoter mixedQuoter = new MixedQuoter(factoryV3, factoryV2, weth, ICLQuoter(clQuoter));
        console.log("MixedQuoter deployed at:", address(mixedQuoter));

        vm.stopBroadcast();
    }
}
