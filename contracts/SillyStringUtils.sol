// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

/**
 * @title SillyStringUtils
 * @dev A utility library for string manipulations, including a Haiku struct and shruggie function.
 */
library SillyStringUtils {

    // Struct to represent a Haiku
    struct Haiku {
        string line1;
        string line2;
        string line3;
    }

    /**
     * @dev Appends a shruggie emoji (🤷) to the input string.
     * @param _input The string to append to.
     * @return The modified string with the shruggie emoji.
     */
    function shruggie(string memory _input) internal pure returns (string memory) {
        return string.concat(_input, unicode" 🤷");
    }
}
