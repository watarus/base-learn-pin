// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

import "./SillyStringUtils.sol";

/**
 * @title ImportsExercise
 * @dev Base Documentation Imports Exercise Implementation
 * @notice Demonstrates library imports and struct usage
 */
contract ImportsExercise {
    using SillyStringUtils for SillyStringUtils.Haiku;
    
    // Public instance of Haiku
    SillyStringUtils.Haiku public haiku;
    
    /**
     * @dev Save haiku with three lines
     * @param _line1 First line of the haiku
     * @param _line2 Second line of the haiku
     * @param _line3 Third line of the haiku
     */
    function saveHaiku(
        string memory _line1,
        string memory _line2,
        string memory _line3
    ) public {
        haiku.line1 = _line1;
        haiku.line2 = _line2;
        haiku.line3 = _line3;
    }
    
    /**
     * @dev Get the haiku as a Haiku type
     * @return The complete haiku struct
     */
    function getHaiku() public view returns (SillyStringUtils.Haiku memory) {
        return haiku;
    }
    
    /**
     * @dev Add shruggie emoji to line3 without modifying original haiku
     * @return Modified haiku with shruggie emoji added to line3
     */
    function shruggieHaiku() public view returns (SillyStringUtils.Haiku memory) {
        SillyStringUtils.Haiku memory modifiedHaiku = SillyStringUtils.Haiku({
            line1: haiku.line1,
            line2: haiku.line2,
            line3: SillyStringUtils.shruggie(haiku.line3)
        });
        
        return modifiedHaiku;
    }
}
