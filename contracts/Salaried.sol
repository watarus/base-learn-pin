// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "./Employee.sol";

/**
 * @title Salaried
 * @dev Contract for salaried employees
 * @notice Inherits from Employee and implements getAnnualCost
 */
contract Salaried is Employee {
    uint public annualSalary;

    /**
     * @dev Constructor for Salaried
     * @param _idNumber Employee ID number
     * @param _managerId Manager ID number
     * @param _annualSalary Annual salary amount
     */
    constructor(uint _idNumber, uint _managerId, uint _annualSalary) Employee(_idNumber, _managerId) {
        annualSalary = _annualSalary;
    }

    /**
     * @dev Override function to get annual cost
     * @return Annual salary
     */
    function getAnnualCost() public override returns (uint) {
        return annualSalary;
    }
}
