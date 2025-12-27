// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IAuthorizationManager {
    function validateAndConsume(bytes32 authorizationHash) external;
}

/// @title SecureVault
/// @notice Holds pooled funds and executes withdrawals only after explicit authorization
contract SecureVault {
    /// @dev Reference to the AuthorizationManager
    IAuthorizationManager public immutable authorizationManager;

    event Deposit(address indexed from, uint256 amount);
    event Withdrawal(
        address indexed to,
        uint256 amount,
        bytes32 indexed authorizationHash
    );

    error InvalidAmount();
    error InsufficientBalance();

    constructor(address _authorizationManager) {
        authorizationManager = IAuthorizationManager(_authorizationManager);
    }

    /**
     * @notice Accept native currency deposits
     */
    receive() external payable {
        emit Deposit(msg.sender, msg.value);
    }

    /**
     * @notice Withdraw funds using a validated authorization
     * @param recipient Address receiving funds
     * @param amount Amount of native currency to withdraw
     * @param authorizationHash Deterministic authorization reference
     */
    function withdraw(
        address payable recipient,
        uint256 amount,
        bytes32 authorizationHash
    ) external {
        if (amount == 0) revert InvalidAmount();
        if (address(this).balance < amount) revert InsufficientBalance();

        // 🔒 Enforce authorization (exactly-once)
        authorizationManager.validateAndConsume(authorizationHash);

        // 💸 Transfer AFTER all state transitions
        (bool success, ) = recipient.call{value: amount}("");
        require(success, "ETH_TRANSFER_FAILED");

        emit Withdrawal(recipient, amount, authorizationHash);
    }
}
