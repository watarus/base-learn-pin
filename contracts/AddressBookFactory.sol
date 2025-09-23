// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./AddressBook.sol";

/**
 * @title AddressBookFactory
 * @dev Base Documentation New Keyword Exercise - Factory contract
 * @notice This contract creates new AddressBook instances using the 'new' keyword
 */
contract AddressBookFactory {
    
    // Array to store all deployed AddressBook addresses
    address[] public deployedAddressBooks;
    
    // Mapping to track which address books belong to which user
    mapping(address => address[]) public userAddressBooks;
    
    /**
     * @dev Deploy a new AddressBook contract and assign the caller as owner
     * @return The address of the newly created AddressBook contract
     */
    function deploy() public returns (address) {
        // Use the 'new' keyword to create a new AddressBook instance
        // Pass msg.sender as the owner of the new AddressBook
        AddressBook newAddressBook = new AddressBook(msg.sender);
        
        // Get the address of the newly created contract
        address newAddressBookAddress = address(newAddressBook);
        
        // Store the address in our tracking arrays
        deployedAddressBooks.push(newAddressBookAddress);
        userAddressBooks[msg.sender].push(newAddressBookAddress);
        
        return newAddressBookAddress;
    }
    
    /**
     * @dev Get all deployed AddressBook addresses
     * @return An array of all AddressBook contract addresses
     */
    function getAllDeployedAddressBooks() public view returns (address[] memory) {
        return deployedAddressBooks;
    }
    
    /**
     * @dev Get AddressBook addresses for a specific user
     * @param _user The user address to get AddressBooks for
     * @return An array of AddressBook contract addresses owned by the user
     */
    function getUserAddressBooks(address _user) public view returns (address[] memory) {
        return userAddressBooks[_user];
    }
    
    /**
     * @dev Get the total number of deployed AddressBooks
     * @return The number of deployed AddressBook contracts
     */
    function getTotalDeployedCount() public view returns (uint) {
        return deployedAddressBooks.length;
    }
    
    /**
     * @dev Get the number of AddressBooks owned by a specific user
     * @param _user The user address
     * @return The number of AddressBook contracts owned by the user
     */
    function getUserAddressBookCount(address _user) public view returns (uint) {
        return userAddressBooks[_user].length;
    }
}
