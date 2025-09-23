// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

/**
 * @title Employee
 * @dev Abstract contract for employee management
 * @notice Base contract for all employee types
 */
abstract contract Employee {
    uint public idNumber;
    uint public managerId;

    /**
     * @dev Constructor for Employee
     * @param _idNumber Employee ID number
     * @param _managerId Manager ID number
     */
    constructor(uint _idNumber, uint _managerId) {
        idNumber = _idNumber;
        managerId = _managerId;
    }

    /**
     * @dev Virtual function to get annual cost
     * @return Annual cost as uint
     */
    function getAnnualCost() public virtual returns (uint);
}
