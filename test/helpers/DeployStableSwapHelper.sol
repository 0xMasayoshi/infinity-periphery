// SPDX-License-Identifier: GPL-2.0-or-later
pragma solidity ^0.8.19;

import {Script} from "forge-std/Script.sol";

interface IOwnable {
    function transferOwnership(address newOwner) external;
}