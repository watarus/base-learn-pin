// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

/**
 * @title ErrorTriageExercise
 * @dev Base Documentation Error Triage Exercise - Fixed Version
 * @notice Demonstrates debugging skills by fixing bugs in the original code
 */
contract ErrorTriageExercise {
    /**
     * Finds the difference between each uint with it's neighbor (a to b, b to c, etc.)
     * and returns a uint array with the absolute integer difference of each pairing.
     * 
     * BUG FIX: Added absolute value calculation using abs() function
     */
    function diffWithNeighbor(
        uint _a,
        uint _b,
        uint _c,
        uint _d
    ) public pure returns (uint[] memory) {
        uint[] memory results = new uint[](3);

        // Calculate absolute differences
        results[0] = _a > _b ? _a - _b : _b - _a;
        results[1] = _b > _c ? _b - _c : _c - _b;
        results[2] = _c > _d ? _c - _d : _d - _c;

        return results;
    }

    /**
     * Changes the _base by the value of _modifier.  Base is always >= 1000.  Modifiers can be
     * between positive and negative 100;
     * 
     * BUG FIX: Added proper type casting and underflow protection
     */
    function applyModifier(
        uint _base,
        int _modifier
    ) public pure returns (uint) {
        // Ensure base is at least 1000
        require(_base >= 1000, "Base must be at least 1000");
        
        // Ensure modifier is within range
        require(_modifier >= -100 && _modifier <= 100, "Modifier must be between -100 and 100");
        
        // Handle negative modifier safely
        if (_modifier < 0) {
            // Convert to uint for subtraction, ensuring no underflow
            uint absModifier = uint(-_modifier);
            require(_base >= absModifier, "Result would be negative");
            return _base - absModifier;
        } else {
            return _base + uint(_modifier);
        }
    }

    /**
     * Pop the last element from the supplied array, and return the popped
     * value (unlike the built-in function)
     * 
     * BUG FIX: Return the value before deleting it, and properly manage array length
     */
    uint[] arr;

    function popWithReturn() public returns (uint) {
        require(arr.length > 0, "Array is empty");
        
        uint index = arr.length - 1;
        uint value = arr[index]; // Store value before deletion
        arr.pop(); // Use pop() to properly reduce array length
        
        return value;
    }

    // The utility functions below are working as expected
    function addToArr(uint _num) public {
        arr.push(_num);
    }

    function getArr() public view returns (uint[] memory) {
        return arr;
    }

    function resetArr() public {
        delete arr;
    }
}
