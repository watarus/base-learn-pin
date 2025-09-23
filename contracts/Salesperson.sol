// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "./Hourly.sol";

/**
 * @title Salesperson
 * @dev Contract for salesperson employees
 * @notice Inherits from Hourly
 */
contract Salesperson is Hourly {
    /**
     * @dev Constructor for Salesperson
     * @param _idNumber Employee ID number
     * @param _managerId Manager ID number
     * @param _hourlyRate Hourly rate
     */
    constructor(uint _idNumber, uint _managerId, uint _hourlyRate) Hourly(_idNumber, _managerId, _hourlyRate) {
        // Salesperson inherits all functionality from Hourly
    }
}
