// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/access/Ownable.sol";

/**
 * @title AddressBook
 * @dev Base Documentation New Keyword Exercise - AddressBook contract
 * @notice This contract manages contacts using the Ownable pattern
 */
contract AddressBook is Ownable {
    
    // Custom error for contact not found
    error ContactNotFound(uint id);
    
    // Contact struct definition
    struct Contact {
        uint id;
        string firstName;
        string lastName;
        uint[] phoneNumbers;
    }
    
    // Storage for contacts
    mapping(uint => Contact) public contacts;
    
    // Array to track all contact IDs for iteration
    uint[] private contactIds;
    
    // Counter for generating unique IDs
    uint private nextId = 1;
    
    /**
     * @dev Constructor that sets the initial owner
     * @param _owner The address that will own this AddressBook
     */
    constructor(address _owner) Ownable(_owner) {}
    
    /**
     * @dev Add a new contact (only owner)
     * @param _firstName First name of the contact
     * @param _lastName Last name of the contact
     * @param _phoneNumbers Array of phone numbers
     * @return The ID of the newly created contact
     */
    function addContact(
        string memory _firstName,
        string memory _lastName,
        uint[] memory _phoneNumbers
    ) public onlyOwner returns (uint) {
        uint contactId = nextId++;
        
        Contact storage newContact = contacts[contactId];
        newContact.id = contactId;
        newContact.firstName = _firstName;
        newContact.lastName = _lastName;
        
        // Copy phone numbers array
        for (uint i = 0; i < _phoneNumbers.length; i++) {
            newContact.phoneNumbers.push(_phoneNumbers[i]);
        }
        
        contactIds.push(contactId);
        
        return contactId;
    }
    
    /**
     * @dev Delete a contact by ID (only owner)
     * @param _id The ID of the contact to delete
     */
    function deleteContact(uint _id) public onlyOwner {
        if (contacts[_id].id == 0) {
            revert ContactNotFound(_id);
        }
        
        // Remove from contactIds array
        for (uint i = 0; i < contactIds.length; i++) {
            if (contactIds[i] == _id) {
                contactIds[i] = contactIds[contactIds.length - 1];
                contactIds.pop();
                break;
            }
        }
        
        // Delete the contact
        delete contacts[_id];
    }
    
    /**
     * @dev Get contact information by ID
     * @param _id The ID of the contact to retrieve
     * @return The Contact struct
     */
    function getContact(uint _id) public view returns (Contact memory) {
        if (contacts[_id].id == 0) {
            revert ContactNotFound(_id);
        }
        return contacts[_id];
    }
    
    /**
     * @dev Get all contacts
     * @return An array of all Contact structs
     */
    function getAllContacts() public view returns (Contact[] memory) {
        Contact[] memory allContacts = new Contact[](contactIds.length);
        
        for (uint i = 0; i < contactIds.length; i++) {
            allContacts[i] = contacts[contactIds[i]];
        }
        
        return allContacts;
    }
    
    /**
     * @dev Get the number of contacts
     * @return The number of contacts
     */
    function getContactCount() public view returns (uint) {
        return contactIds.length;
    }
    
    /**
     * @dev Get all contact IDs
     * @return An array of all contact IDs
     */
    function getContactIds() public view returns (uint[] memory) {
        return contactIds;
    }
}
