// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

/**
 * @title EmployeeStorage
 * @dev Base Documentation Storage Exercise Implementation
 * @notice This contract demonstrates storage optimization and variable packing
 */
contract EmployeeStorage {
    
    // Custom error for too many shares
    error TooManyShares(uint totalShares);
    
    // Storage optimization - variable packing
    // Group small variables together for efficient storage
    uint16 private shares;        // 2 bytes - shares (0-5000, so uint16 is sufficient)
    uint24 private salary;        // 3 bytes - salary (0-1,000,000, so uint24 is sufficient)
    uint8 private padding;        // 1 byte - padding to align to 32-byte boundary
    
    // These variables will be packed into the same storage slot (32 bytes total)
    // shares (2) + salary (3) + padding (1) = 6 bytes, leaving 26 bytes unused
    
    // Large variables that need separate storage slots
    string public name;           // Dynamic size - separate slot
    uint256 public idNumber;      // 32 bytes - separate slot
    
    /**
     * @dev Constructor to initialize employee data
     * @param _shares Number of shares (must be 1000 for test)
     * @param _name Employee name (must be "Pat" for test)
     * @param _salary Employee salary (must be 50000 for test)
     * @param _idNumber Employee ID number (must be 112358132134 for test)
     */
    constructor(
        uint16 _shares,
        string memory _name,
        uint24 _salary,
        uint256 _idNumber
    ) {
        shares = _shares;
        name = _name;
        salary = _salary;
        idNumber = _idNumber;
    }
    
    /**
     * @dev View employee salary
     * @return Employee's salary
     */
    function viewSalary() public view returns (uint24) {
        return salary;
    }
    
    /**
     * @dev View employee shares
     * @return Employee's number of shares
     */
    function viewShares() public view returns (uint16) {
        return shares;
    }
    
    /**
     * @dev Grant additional shares to employee
     * @param _newShares Number of new shares to grant
     */
    function grantShares(uint16 _newShares) public {
        // Check if new shares amount is too large
        if (_newShares > 5000) {
            revert("Too many shares");
        }
        
        // Calculate total shares after adding new shares
        uint32 totalShares = uint32(shares) + uint32(_newShares);
        
        // Check if total would exceed 5000 shares
        if (totalShares > 5000) {
            revert TooManyShares(totalShares);
        }
        
        // Update shares
        shares = uint16(totalShares);
    }
    
    /**
     * @dev Check for packing - used by unit tests
     * @param _slot Storage slot to check
     * @return r Value stored in the slot
     */
    function checkForPacking(uint _slot) public view returns (uint r) {
        assembly {
            r := sload(_slot)
        }
    }
    
    /**
     * @dev Debug function to reset shares to 1000
     * Warning: Anyone can use this function at any time!
     */
    function debugResetShares() public {
        shares = 1000;
    }
}
