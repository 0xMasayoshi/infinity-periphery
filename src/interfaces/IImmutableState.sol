// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {IVault} from "v4-core/src/interfaces/IVault.sol";

/// @title IImmutableState
/// @notice Interface for the ImmutableState contract
interface IImmutableState {
    /// @notice The V4 Vault contract
    function vault() external view returns (IVault);
}
