// SPDX-License-Identifier: MIT
pragma solidity 0.8.26;

import "forge-std/Script.sol";
import {Tochi, tochiLib} from "tochi/Tochi.sol";
import {BaseScript} from "./BaseScript.sol";
import {IVault} from "v4-core/src/interfaces/IVault.sol";
import {ICLPoolManager} from "v4-core/src/pool-cl/interfaces/ICLPoolManager.sol";
import {IAllowanceTransfer} from "permit2/src/interfaces/IAllowanceTransfer.sol";
import {CLPositionManager} from "../src/pool-cl/CLPositionManager.sol";
import {ICLPositionDescriptor} from "../src/pool-cl/interfaces/ICLPositionDescriptor.sol";
import {IWETH9} from "../src/interfaces/external/IWETH9.sol";

using tochiLib for Tochi;

/**
 * @dev DeployCLPositionManagerScript runs one transaction:
 *   1) deploy a new CLPositionManager with configured parameters
 *
 * @notice Uses config keys:
 *   vault, clPoolManager, permit2,
 *   clPositionManagerUnsubscribeGasLimit, clPositionDescriptor, weth
 *
 * Usage:
 *   CONFIG=$NETWORK PRIVATE_KEY=$PRIVATE_KEY forge script \
 *     script/02_DeployCLPositionManager.s.sol:DeployCLPositionManager \
 *     -vvv --rpc-url $RPC_URL --broadcast --slow --verify
 */
contract DeployCLPositionManager is BaseScript {
    function run() public {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        address deployer = vm.addr(deployerPrivateKey);

        address vault = tochi.getAddress("vault");
        address clPoolManager = tochi.getAddress("clPoolManager");
        address permit2 = tochi.getAddress("permit2");
        uint256 unsubscribeGasLimit = tochi.getUint("clPositionManagerUnsubscribeGasLimit");
        address clPositionDescriptor = tochi.getAddress("clPositionDescriptor");
        address weth = tochi.getAddress("weth");

        console.log("Deployer address:", deployer);
        console.log("Vault address:", vault);
        console.log("CLPoolManager address:", clPoolManager);
        console.log("Permit2 address:", permit2);
        console.log("UnsubscribeGasLimit:", unsubscribeGasLimit);
        console.log("CLPositionDescriptor address:", clPositionDescriptor);
        console.log("WETH address:", weth);

        vm.startBroadcast(deployerPrivateKey);

        console.log("Deploying CLPositionManager...");
        CLPositionManager clPositionManager = new CLPositionManager(
            IVault(vault),
            ICLPoolManager(clPoolManager),
            IAllowanceTransfer(permit2),
            unsubscribeGasLimit,
            ICLPositionDescriptor(clPositionDescriptor),
            IWETH9(weth)
        );
        console.log("CLPositionManager deployed at:", address(clPositionManager));

        vm.stopBroadcast();
    }
}
