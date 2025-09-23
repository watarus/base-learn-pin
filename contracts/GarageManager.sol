// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

/**
 * @title GarageManager
 * @dev Base Documentation Structs Exercise Implementation
 * @notice This contract demonstrates structs and mapping usage for car management
 */
contract GarageManager {
    
    // Custom error for invalid car index
    error BadCarIndex(uint index);
    
    // Car struct definition
    struct Car {
        string make;
        string model;
        string color;
        uint numberOfDoors;
    }
    
    // Public mapping to store cars by user address
    mapping(address => Car[]) public garage;
    
    
    /**
     * @dev Add a car to the user's garage
     * @param _make Car make
     * @param _model Car model
     * @param _color Car color
     * @param _numberOfDoors Number of doors
     */
    function addCar(
        string memory _make,
        string memory _model,
        string memory _color,
        uint _numberOfDoors
    ) public {
        Car memory newCar = Car({
            make: _make,
            model: _model,
            color: _color,
            numberOfDoors: _numberOfDoors
        });
        
        garage[msg.sender].push(newCar);
    }
    
    /**
     * @dev Get all cars for the calling user
     * @return cars Array of cars owned by the caller
     */
    function getMyCars() public view returns (Car[] memory cars) {
        return garage[msg.sender];
    }
    
    /**
     * @dev Get all cars for any given user
     * @param _user User address to get cars for
     * @return cars Array of cars owned by the specified user
     */
    function getUserCars(address _user) public view returns (Car[] memory cars) {
        return garage[_user];
    }
    
    /**
     * @dev Update a car at a specific index
     * @param _index Index of the car to update
     * @param _make New car make
     * @param _model New car model
     * @param _color New car color
     * @param _numberOfDoors New number of doors
     */
    function updateCar(
        uint _index,
        string memory _make,
        string memory _model,
        string memory _color,
        uint _numberOfDoors
    ) public {
        // Check if the index is valid
        if (_index >= garage[msg.sender].length) {
            revert BadCarIndex(_index);
        }
        
        // Update the car
        garage[msg.sender][_index] = Car({
            make: _make,
            model: _model,
            color: _color,
            numberOfDoors: _numberOfDoors
        });
    }
    
    /**
     * @dev Reset the caller's garage (delete all cars)
     */
    function resetMyGarage() public {
        delete garage[msg.sender];
    }
    
}
