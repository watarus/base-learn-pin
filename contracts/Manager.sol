// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

/**
 * @title Manager
 * @dev Contract for manager functionality
 * @notice Manages employee reports
 */
contract Manager {
    uint[] public employeeIds;

    /**
     * @dev Add employee ID to reports
     * @param _employeeId Employee ID to add
     */
    function addReport(uint _employeeId) public {
        employeeIds.push(_employeeId);
    }

    /**
     * @dev Reset reports array to empty
     */
    function resetReports() public {
        delete employeeIds;
    }
}
