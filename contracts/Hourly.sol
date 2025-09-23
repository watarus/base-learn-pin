// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "./Employee.sol";

/**
 * @title Hourly
 * @dev Contract for hourly employees
 * @notice Inherits from Employee and implements getAnnualCost
 */
contract Hourly is Employee {
    uint public hourlyRate;

    /**
     * @dev Constructor for Hourly
     * @param _idNumber Employee ID number
     * @param _managerId Manager ID number
     * @param _hourlyRate Hourly rate
     */
    constructor(uint _idNumber, uint _managerId, uint _hourlyRate) Employee(_idNumber, _managerId) {
        hourlyRate = _hourlyRate;
    }

    /**
     * @dev Override function to get annual cost
     * @return Annual cost (hourly rate * 2080 hours)
     */
    function getAnnualCost() public override returns (uint) {
        return hourlyRate * 2080;
    }
}
