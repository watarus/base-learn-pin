// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "./Salaried.sol";
import "./Manager.sol";

/**
 * @title EngineeringManager
 * @dev Contract for engineering manager employees
 * @notice Inherits from both Salaried and Manager
 */
contract EngineeringManager is Salaried, Manager {
    /**
     * @dev Constructor for EngineeringManager
     * @param _idNumber Employee ID number
     * @param _managerId Manager ID number
     * @param _annualSalary Annual salary amount
     */
    constructor(uint _idNumber, uint _managerId, uint _annualSalary) Salaried(_idNumber, _managerId, _annualSalary) {
        // EngineeringManager inherits functionality from both Salaried and Manager
    }
}
