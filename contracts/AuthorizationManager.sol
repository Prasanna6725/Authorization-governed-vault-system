// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract AuthorizationManager {
    /// @dev Vault allowed to consume authorizations
    address public immutable vault;

    /// @dev authorizationHash => consumed
    mapping(bytes32 => bool) public consumed;

    event AuthorizationConsumed(bytes32 indexed authHash);

    error NotVault();
    error AuthorizationAlreadyUsed();

    constructor(address _vault) {
        vault = _vault;
    }

    /**
     * @notice Validate and consume an authorization
     * @dev Exactly-once semantics enforced here
     */
    function validateAndConsume(
        bytes32 authHash
    ) external {
        if (msg.sender != vault) revert NotVault();
        if (consumed[authHash]) revert AuthorizationAlreadyUsed();

        consumed[authHash] = true;

        emit AuthorizationConsumed(authHash);
    }
}
