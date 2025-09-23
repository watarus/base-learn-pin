// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

/**
 * @title FavoriteRecords
 * @dev Base Documentation Mappings Exercise Implementation
 * @notice This contract demonstrates nested mappings and custom errors
 */
contract FavoriteRecords {
    
    // Custom error for not approved records
    error NotApproved(string recordName);
    
    // Public mapping to track approved records
    mapping(string => bool) public approvedRecords;
    
    // Nested mapping: user address => record name => is favorite
    mapping(address => mapping(string => bool)) public userFavorites;
    
    // Helper array to store all approved record names for iteration
    string[] public approvedRecordNames;
    
    /**
     * @dev Constructor to load approved records
     */
    constructor() {
        _loadApprovedRecords();
    }
    
    /**
     * @dev Load approved records into the mapping
     * @notice Private function called in constructor
     */
    function _loadApprovedRecords() private {
        string[9] memory records = [
            "Thriller",
            "Back in Black", 
            "The Bodyguard",
            "The Dark Side of the Moon",
            "Their Greatest Hits (1971-1975)",
            "Hotel California",
            "Come On Over",
            "Rumours",
            "Saturday Night Fever"
        ];
        
        for (uint i = 0; i < records.length; i++) {
            approvedRecords[records[i]] = true;
            approvedRecordNames.push(records[i]);
        }
    }
    
    /**
     * @dev Get all approved records
     * @return records Array of all approved record names
     */
    function getApprovedRecords() public view returns (string[] memory records) {
        return approvedRecordNames;
    }
    
    /**
     * @dev Add a record to user's favorites
     * @param _recordName Name of the record to add
     */
    function addRecord(string memory _recordName) public {
        // Check if the record is approved
        if (!approvedRecords[_recordName]) {
            revert NotApproved(_recordName);
        }
        
        // Add to user's favorites
        userFavorites[msg.sender][_recordName] = true;
    }
    
    /**
     * @dev Get user's favorite records
     * @param _user User address to get favorites for
     * @return favorites Array of user's favorite record names
     */
    function getUserFavorites(address _user) public view returns (string[] memory favorites) {
        // Count how many favorites the user has
        uint favoriteCount = 0;
        for (uint i = 0; i < approvedRecordNames.length; i++) {
            if (userFavorites[_user][approvedRecordNames[i]]) {
                favoriteCount++;
            }
        }
        
        // Create array with correct size
        favorites = new string[](favoriteCount);
        
        // Fill the array with user's favorites
        uint index = 0;
        for (uint i = 0; i < approvedRecordNames.length; i++) {
            if (userFavorites[_user][approvedRecordNames[i]]) {
                favorites[index] = approvedRecordNames[i];
                index++;
            }
        }
        
        return favorites;
    }
    
    /**
     * @dev Reset user's favorites
     * @notice Only the user themselves can reset their favorites
     */
    function resetUserFavorites() public {
        // Reset all favorites for the caller
        for (uint i = 0; i < approvedRecordNames.length; i++) {
            userFavorites[msg.sender][approvedRecordNames[i]] = false;
        }
    }
    
    /**
     * @dev Check if a specific record is approved
     * @param _recordName Name of the record to check
     * @return isApproved Whether the record is approved
     */
    function isRecordApproved(string memory _recordName) public view returns (bool isApproved) {
        return approvedRecords[_recordName];
    }
    
    /**
     * @dev Check if a user has a specific record as favorite
     * @param _user User address to check
     * @param _recordName Name of the record to check
     * @return isFavorite Whether the user has this record as favorite
     */
    function isUserFavorite(address _user, string memory _recordName) public view returns (bool isFavorite) {
        return userFavorites[_user][_recordName];
    }
    
    /**
     * @dev Get the number of approved records
     * @return count Number of approved records
     */
    function getApprovedRecordsCount() public view returns (uint count) {
        return approvedRecordNames.length;
    }
    
    /**
     * @dev Get the number of user's favorite records
     * @param _user User address to check
     * @return count Number of user's favorite records
     */
    function getUserFavoritesCount(address _user) public view returns (uint count) {
        uint favoriteCount = 0;
        for (uint i = 0; i < approvedRecordNames.length; i++) {
            if (userFavorites[_user][approvedRecordNames[i]]) {
                favoriteCount++;
            }
        }
        return favoriteCount;
    }
}
