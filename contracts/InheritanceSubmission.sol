// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

/**
 * @title InheritanceSubmission
 * @dev Contract for submitting inheritance exercise addresses
 * @notice Stores addresses of deployed Salesperson and EngineeringManager contracts
 */
contract InheritanceSubmission {
    address public salesPerson;
    address public engineeringManager;

    /**
     * @dev Constructor for InheritanceSubmission
     * @param _salesPerson Address of deployed Salesperson contract
     * @param _engineeringManager Address of deployed EngineeringManager contract
     */
    constructor(address _salesPerson, address _engineeringManager) {
        salesPerson = _salesPerson;
        engineeringManager = _engineeringManager;
    }
}
