// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

/**
 * @title ControlStructures
 * @dev Base Documentation Control Structures Exercise Implementation
 * @notice This contract demonstrates control structures as per Base exercise requirements
 */
contract ControlStructures {
    
    // Custom error for AfterHours
    error AfterHours(uint _time);
    
    /**
     * @dev Smart Contract FizzBuzz
     * @param _number Number to check
     * @return result Fizz, Buzz, FizzBuzz, or Splat
     */
    function fizzBuzz(uint _number) public pure returns (string memory result) {
        if (_number % 3 == 0 && _number % 5 == 0) {
            return "FizzBuzz";
        } else if (_number % 3 == 0) {
            return "Fizz";
        } else if (_number % 5 == 0) {
            return "Buzz";
        } else {
            return "Splat";
        }
    }
    
    /**
     * @dev Do Not Disturb function
     * @param _time Time in 24-hour format (e.g., 1430 for 2:30 PM)
     * @return result Time-based greeting or error
     */
    function doNotDisturb(uint _time) public pure returns (string memory result) {
        // If time is greater than or equal to 2400, trigger a panic
        if (_time >= 2400) {
            assert(false); // This will trigger a panic
        }
        
        // If time is greater than 2200 or less than 800, revert with custom error
        if (_time > 2200 || _time < 800) {
            revert AfterHours(_time);
        }
        
        // If time is between 1200 and 1259, revert with string message
        if (_time >= 1200 && _time <= 1259) {
            revert("At lunch!");
        }
        
        // If time is between 800 and 1199, return "Morning!"
        if (_time >= 800 && _time <= 1199) {
            return "Morning!";
        }
        
        // If time is between 1300 and 1799, return "Afternoon!"
        if (_time >= 1300 && _time <= 1799) {
            return "Afternoon!";
        }
        
        // If time is between 1800 and 2200, return "Evening!"
        if (_time >= 1800 && _time <= 2200) {
            return "Evening!";
        }
        
        // This should never be reached due to the conditions above
        return "Unknown time";
    }
}
