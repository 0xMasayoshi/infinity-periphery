// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Script.sol";
import {Tochi, tochiLib} from "tochi/Tochi.sol";
import {BaseScript} from "./BaseScript.sol";
import {CLPositionDescriptorOffChain} from "../src/pool-cl/CLPositionDescriptorOffChain.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

using tochiLib for Tochi;

/**
 * @dev DeployCLPositionDescriptorOffChainScript runs two transactions:
 *   1) deploy a CLPositionDescriptorOffChain with configured baseTokenURI
 *   2) transfer ownership to the configured owner
 *
 * @notice After running this script, the owner must call acceptOwnership() on the deployed contract.
 *
 * Usage:
 *   CONFIG=$NETWORK PRIVATE_KEY=$PRIVATE_KEY forge script \
 *     script/01_DeployCLPositionDescriptorOffchain.s.sol:DeployCLPositionDescriptorOffChain \
 *     -vvv --rpc-url $RPC_URL --broadcast --slow --verify
 */
contract DeployCLPositionDescriptorOffChain is BaseScript {
    function run() public {
        uint256 deployerKey = vm.envUint("PRIVATE_KEY");
        address deployer = vm.addr(deployerKey);
        string memory baseTokenURI = tochi.getString("clPositionDescriptorTokenUri");
        address owner = tochi.getAddress("owner");

        console.log("Deployer address:", deployer);
        console.log("BaseTokenURI:", baseTokenURI);
        console.log("Owner address:", owner);

        vm.startBroadcast(deployerKey);

        // 1/2: Deploy CLPositionDescriptorOffChain
        console.log("1/2: Deploying CLPositionDescriptorOffChain...");
        CLPositionDescriptorOffChain clPositionDescriptor = new CLPositionDescriptorOffChain(baseTokenURI);
        console.log("CLPositionDescriptor deployed at:", address(clPositionDescriptor));

        // 2/2: Transfer ownership to owner
        console.log("2/2: Transferring ownership to owner...");
        clPositionDescriptor.transferOwnership(owner);
        console.log("Ownership transfer initiated; owner must accept.");

        vm.stopBroadcast();
    }
}
