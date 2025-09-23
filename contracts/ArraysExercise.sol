// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

// Import for events and advanced functionality
import "hardhat/console.sol";

/**
 * @title ArraysExercise
 * @dev Base Camp Guild Arrays Pin NFT Solution with comprehensive Solidity features
 * @notice This contract demonstrates various Solidity concepts including arrays, storage, mappings, structs, inheritance, and more
 */
contract ArraysExercise {
    // Initial array of numbers from 1 to 10
    uint[] public numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
    
    // Arrays for timestamp tracking
    address[] public senders;
    uint[] public timestamps;
    
    // Y2K timestamp: January 1, 2000 00:00:00 UTC
    uint256 public constant Y2K_TIMESTAMP = 946702800;
    
    // Storage optimization - variable packing (Base docs: How Storage Works)
    // Optimized: Small variables packed together
    uint8 public smallNumber1; // 1 byte
    uint8 public smallNumber2; // 1 byte - will be packed with smallNumber1
    uint16 public mediumNumber; // 2 bytes - will be packed with smallNumber1 and smallNumber2
    uint256 public largeNumber; // 32 bytes - separate slot
    
    // Inefficient storage example (for demonstration)
    uint8 public inefficientSmall1; // 1 byte
    uint256 public inefficientLarge; // 32 bytes - breaks packing
    uint8 public inefficientSmall2; // 1 byte - separate slot due to large variable in between
    
    // Storage vs Memory vs Stack demonstration
    uint256 public storageVariable; // Persistent, expensive
    uint256 public anotherStorageVariable; // Another storage slot
    
    // Mappings (Base docs: The Mapping Type)
    mapping(address => uint) public favoriteNumbers;
    mapping(address => bool) public hasFavorite;
    mapping(address => string) public userNames;
    mapping(uint => address) public numberToAddress;
    
    // Structs (Base docs: Structs)
    struct User {
        string name;
        uint favoriteNumber;
        uint registrationTime;
        bool isActive;
    }
    
    // Nested mappings with structs
    mapping(address => User) public users;
    mapping(address => uint[]) public userNumbers;
    
    // Events (Base docs: Events)
    event NumberAdded(address indexed user, uint number);
    event UserRegistered(address indexed user, string name, uint favoriteNumber);
    event FavoriteNumberUpdated(address indexed user, uint oldNumber, uint newNumber);
    event StorageOptimized(uint8 small1, uint8 small2, uint256 large);
    
    // Modifiers (Base docs: Function Modifiers)
    modifier onlyRegistered() {
        require(hasFavorite[msg.sender], "User not registered");
        _;
    }
    
    modifier validNumber(uint _number) {
        require(_number > 0 && _number <= 1000, "Number must be between 1 and 1000");
        _;
    }
    
    modifier onlyActive() {
        require(users[msg.sender].isActive, "User account is not active");
        _;
    }
    
    // Owner functionality
    address public owner;
    
    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this function");
        _;
    }
    
    constructor() {
        owner = msg.sender;
    }
    
    /**
     * @dev Returns the complete numbers array
     * @return The entire numbers array
     */
    function getNumbers() public view returns (uint[] memory) {
        return numbers;
    }
    
    /**
     * @dev Resets the numbers array back to initial values [1,2,3,4,5,6,7,8,9,10]
     * Uses gas-efficient method without .push()
     */
    function resetNumbers() public {
        // Clear the array first
        delete numbers;
        
        // Initialize with values 1-10 (gas efficient)
        numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
    }
    
    /**
     * @dev Appends an array of unsigned integers to the existing numbers array
     * @param _toAppend Array of uint values to append
     */
    function appendToNumbers(uint[] calldata _toAppend) public {
        for (uint i = 0; i < _toAppend.length; i++) {
            numbers.push(_toAppend[i]);
        }
    }
    
    /**
     * @dev Saves the calling address and provided timestamp
     * @param _unixTimestamp Unix timestamp to save
     */
    function saveTimestamp(uint _unixTimestamp) public {
        senders.push(msg.sender);
        timestamps.push(_unixTimestamp);
    }
    
    /**
     * @dev Filters and returns timestamps and senders after Y2K (January 1, 2000)
     * @return _timestamps Array of timestamps after Y2K
     * @return _senders Array of corresponding sender addresses
     */
    function afterY2K() public view returns (uint[] memory _timestamps, address[] memory _senders) {
        // First, count how many timestamps are after Y2K
        uint count = 0;
        for (uint i = 0; i < timestamps.length; i++) {
            if (timestamps[i] > Y2K_TIMESTAMP) {
                count++;
            }
        }
        
        // Create arrays with the correct size
        _timestamps = new uint[](count);
        _senders = new address[](count);
        
        // Fill the arrays with filtered data
        uint index = 0;
        for (uint i = 0; i < timestamps.length; i++) {
            if (timestamps[i] > Y2K_TIMESTAMP) {
                _timestamps[index] = timestamps[i];
                _senders[index] = senders[i];
                index++;
            }
        }
        
        return (_timestamps, _senders);
    }
    
    /**
     * @dev Resets the senders array to empty state
     */
    function resetSenders() public {
        delete senders;
    }
    
    /**
     * @dev Resets the timestamps array to empty state
     */
    function resetTimestamps() public {
        delete timestamps;
    }
    
    /**
     * @dev Returns the length of the numbers array
     * @return Length of numbers array
     */
    function getNumbersLength() public view returns (uint) {
        return numbers.length;
    }
    
    /**
     * @dev Returns the length of the senders array
     * @return Length of senders array
     */
    function getSendersLength() public view returns (uint) {
        return senders.length;
    }
    
    /**
     * @dev Returns the length of the timestamps array
     * @return Length of timestamps array
     */
    function getTimestampsLength() public view returns (uint) {
        return timestamps.length;
    }
    
    /**
     * @dev Adds two uint values with overflow protection
     * @param _a First number to add
     * @param _b Second number to add
     * @return sum The sum of _a and _b, or 0 if overflow
     * @return error True if overflow occurred, false otherwise
     */
    function adder(uint _a, uint _b) public pure returns (uint sum, bool error) {
        // Check for overflow: if _a > type(uint).max - _b, then _a + _b will overflow
        if (_a > type(uint).max - _b) {
            return (0, true); // Overflow occurred
        }
        
        sum = _a + _b;
        return (sum, false); // No overflow
    }
    
    /**
     * @dev Subtracts two uint values with underflow protection
     * @param _a Number to subtract from
     * @param _b Number to subtract
     * @return difference The difference of _a and _b, or 0 if underflow
     * @return error True if underflow occurred, false otherwise
     */
    function subtractor(uint _a, uint _b) public pure returns (uint difference, bool error) {
        // Check for underflow: if _a < _b, then _a - _b will underflow
        if (_a < _b) {
            return (0, true); // Underflow occurred
        }
        
        difference = _a - _b;
        return (difference, false); // No underflow
    }
    
    // Custom errors for better gas efficiency
    error OddNumberSubmitted(uint _first, uint _second);
    error InvalidRange(uint _min, uint _max);
    error ArrayTooLarge(uint _length);
    
    /**
     * @dev Conditional control structure example - only add even numbers
     * @param _first First number to add
     * @param _second Second number to add
     * @return sum The sum of even numbers
     */
    function onlyAddEvenNumbers(uint _first, uint _second) public pure returns (uint sum) {
        if (_first % 2 != 0 || _second % 2 != 0) {
            revert OddNumberSubmitted(_first, _second);
        }
        return _first + _second;
    }
    
    /**
     * @dev Iterative control structure - sum numbers in range
     * @param _min Minimum number (inclusive)
     * @param _max Maximum number (inclusive)
     * @return total Sum of all numbers in range
     */
    function sumNumbersInRange(uint _min, uint _max) public pure returns (uint total) {
        if (_min > _max) {
            revert InvalidRange(_min, _max);
        }
        
        // Prevent gas limit issues with very large ranges
        if (_max - _min > 1000) {
            revert ArrayTooLarge(_max - _min);
        }
        
        for (uint i = _min; i <= _max; i++) {
            total += i;
        }
        
        return total;
    }
    
    /**
     * @dev While loop example - count down from number
     * @param _start Starting number
     * @return count Number of iterations
     */
    function countDown(uint _start) public pure returns (uint count) {
        uint current = _start;
        
        while (current > 0) {
            count++;
            current--;
            
            // Safety check to prevent infinite loops
            if (count > 1000) {
                break;
            }
        }
        
        return count;
    }
    
    /**
     * @dev Do-while loop example - process until condition met
     * @param _target Target value to reach
     * @return iterations Number of iterations performed
     */
    function processUntilTarget(uint _target) public pure returns (uint iterations) {
        uint current = 0;
        
        do {
            current += 2; // Increment by 2
            iterations++;
            
            // Safety check
            if (iterations > 1000) {
                break;
            }
        } while (current < _target);
        
        return iterations;
    }
    
    /**
     * @dev For loop with continue and break examples
     * @param _limit Maximum number to process
     * @return evenCount Count of even numbers
     * @return oddCount Count of odd numbers
     */
    function processWithContinueBreak(uint _limit) public pure returns (uint evenCount, uint oddCount) {
        for (uint i = 1; i <= _limit; i++) {
            // Break at 50 to prevent gas issues
            if (i > 50) {
                break;
            }
            
            // Skip odd numbers
            if (i % 2 == 1) {
                oddCount++;
                continue;
            }
            
            evenCount++;
        }
        
        return (evenCount, oddCount);
    }
    
    /**
     * @dev Legacy require pattern example (for comparison)
     * @param _first First number
     * @param _second Second number
     * @return sum Sum of even numbers
     */
    function requireAddEvenNumbers(uint _first, uint _second) public pure returns (uint sum) {
        // Legacy pattern - uses more gas
        require(_first % 2 == 0, "First number is not even");
        require(_second % 2 == 0, "Second number is not even");
        
        return _first + _second;
    }
    
    /**
     * @dev Assert example - for internal validation
     * @param _validatedInput Pre-validated even number
     * @return result Processed result
     */
    function processEvenNumber(uint _validatedInput) public pure returns (uint result) {
        // Assert should never trigger in normal operation
        assert(_validatedInput % 2 == 0);
        
        result = _validatedInput * 2;
        return result;
    }
    
    /**
     * @dev Complex conditional example with multiple conditions
     * @param _number Number to categorize
     * @return category Category string
     */
    function categorizeNumber(uint _number) public pure returns (string memory category) {
        if (_number == 0) {
            return "zero";
        } else if (_number % 2 == 0 && _number < 100) {
            return "small even";
        } else if (_number % 2 == 0 && _number >= 100) {
            return "large even";
        } else if (_number % 2 == 1 && _number < 100) {
            return "small odd";
        } else {
            return "large odd";
        }
    }
    
    // ===== STORAGE OPTIMIZATION FUNCTIONS =====
    
    /**
     * @dev Demonstrates storage optimization with variable packing
     * @param _small1 First small number
     * @param _small2 Second small number  
     * @param _medium Medium number
     * @param _large Large number
     */
    function setStorageOptimized(uint8 _small1, uint8 _small2, uint16 _medium, uint256 _large) public {
        smallNumber1 = _small1;
        smallNumber2 = _small2;
        mediumNumber = _medium;
        largeNumber = _large;
        
        emit StorageOptimized(_small1, _small2, _large);
    }
    
    /**
     * @dev Demonstrates inefficient storage usage (for comparison)
     * @param _small1 First small number
     * @param _large Large number
     * @param _small2 Second small number
     */
    function setStorageInefficient(uint8 _small1, uint256 _large, uint8 _small2) public {
        inefficientSmall1 = _small1;
        inefficientLarge = _large;
        inefficientSmall2 = _small2;
    }
    
    /**
     * @dev Demonstrates memory vs storage efficiency
     * @param _data Data to process
     * @return result Processed result
     */
    function processWithMemory(uint _data) public pure returns (uint result) {
        // Local variable - temporary, gas efficient
        uint temp = _data * 2;
        result = temp + 10;
        return result;
    }
    
    /**
     * @dev Demonstrates storage operations (expensive)
     * @param _data Data to store
     */
    function processWithStorage(uint _data) public {
        // Storage operations are expensive
        storageVariable = _data;
        anotherStorageVariable = _data * 2;
    }
    
    /**
     * @dev Demonstrates stack efficiency (most efficient)
     * @param _a First number
     * @param _b Second number
     * @return result Direct calculation result
     */
    function processWithStack(uint _a, uint _b) public pure returns (uint result) {
        // Direct calculation - most gas efficient
        return _a + _b;
    }
    
    /**
     * @dev Less efficient version with temporary variable
     * @param _a First number
     * @param _b Second number
     * @return result Calculation result
     */
    function processWithStackLessEfficient(uint _a, uint _b) public pure returns (uint result) {
        // Less efficient - uses temporary variable
        uint temp = _a + _b;
        return temp;
    }
    
    /**
     * @dev Demonstrates key-value store model
     * @param _key Key for storage
     * @param _value Value to store
     */
    function demonstrateKeyValueStore(uint _key, uint _value) public {
        // This demonstrates the key-value store model
        // The key is the storage slot position, value is what we store
        if (_key == 0) {
            storageVariable = _value;
        } else if (_key == 1) {
            anotherStorageVariable = _value;
        }
    }
    
    /**
     * @dev Get storage slot information
     * @return small1 First small number
     * @return small2 Second small number
     * @return medium Medium number
     * @return large Large number
     * @return inefficient1 First inefficient small number
     * @return inefficientLargeVar Inefficient large number
     * @return inefficient2 Second inefficient small number
     */
    function getStorageInfo() public view returns (
        uint8 small1,
        uint8 small2, 
        uint16 medium,
        uint256 large,
        uint8 inefficient1,
        uint256 inefficientLargeVar,
        uint8 inefficient2
    ) {
        return (
            smallNumber1,
            smallNumber2,
            mediumNumber,
            largeNumber,
            inefficientSmall1,
            inefficientLarge,
            inefficientSmall2
        );
    }
    
    // ===== MAPPING FUNCTIONS =====
    
    /**
     * @dev Register a user with favorite number
     * @param _name User's name
     * @param _favoriteNumber User's favorite number
     */
    function registerUser(string memory _name, uint _favoriteNumber) 
        public 
        validNumber(_favoriteNumber) 
    {
        require(!hasFavorite[msg.sender], "User already registered");
        
        // Set mappings
        favoriteNumbers[msg.sender] = _favoriteNumber;
        hasFavorite[msg.sender] = true;
        userNames[msg.sender] = _name;
        numberToAddress[_favoriteNumber] = msg.sender;
        
        // Set struct
        users[msg.sender] = User({
            name: _name,
            favoriteNumber: _favoriteNumber,
            registrationTime: block.timestamp,
            isActive: true
        });
        
        emit UserRegistered(msg.sender, _name, _favoriteNumber);
    }
    
    /**
     * @dev Update favorite number
     * @param _newFavoriteNumber New favorite number
     */
    function updateFavoriteNumber(uint _newFavoriteNumber) 
        public 
        onlyRegistered 
        validNumber(_newFavoriteNumber) 
    {
        uint oldNumber = favoriteNumbers[msg.sender];
        
        // Clear old mapping
        delete numberToAddress[oldNumber];
        
        // Set new mappings
        favoriteNumbers[msg.sender] = _newFavoriteNumber;
        numberToAddress[_newFavoriteNumber] = msg.sender;
        
        // Update struct
        users[msg.sender].favoriteNumber = _newFavoriteNumber;
        
        emit FavoriteNumberUpdated(msg.sender, oldNumber, _newFavoriteNumber);
    }
    
    /**
     * @dev Add number to user's collection
     * @param _number Number to add
     */
    function addUserNumber(uint _number) public onlyRegistered validNumber(_number) {
        userNumbers[msg.sender].push(_number);
        emit NumberAdded(msg.sender, _number);
    }
    
    /**
     * @dev Get all numbers for a user
     * @param _user User address
     * @return userNumbersArray Array of user's numbers
     */
    function getUserNumbers(address _user) public view returns (uint[] memory userNumbersArray) {
        return userNumbers[_user];
    }
    
    /**
     * @dev Get user info
     * @param _user User address
     * @return user User struct
     */
    function getUserInfo(address _user) public view returns (User memory user) {
        return users[_user];
    }
    
    // ===== ADVANCED FUNCTION VISIBILITY =====
    
    /**
     * @dev Internal function for calculations
     * @param _a First number
     * @param _b Second number
     * @return result Calculation result
     */
    function _internalCalculation(uint _a, uint _b) internal pure returns (uint result) {
        result = _a * _b + 100;
    }
    
    /**
     * @dev Private function for validation
     * @param _value Value to validate
     * @return isValid Whether value is valid
     */
    function _isValidValue(uint _value) private pure returns (bool isValid) {
        isValid = _value > 0 && _value < 10000;
    }
    
    /**
     * @dev External function that uses internal functions
     * @param _a First number
     * @param _b Second number
     * @return result Processed result
     */
    function processWithInternal(uint _a, uint _b) external pure returns (uint result) {
        require(_isValidValue(_a) && _isValidValue(_b), "Invalid input values");
        result = _internalCalculation(_a, _b);
    }
    
    // ===== ADDRESS AND PAYABLE FUNCTIONS =====
    
    /**
     * @dev Check if address is contract
     * @param _addr Address to check
     * @return isContractAddress Whether address is a contract
     */
    function isContract(address _addr) public view returns (bool isContractAddress) {
        uint size;
        assembly {
            size := extcodesize(_addr)
        }
        return size > 0;
    }
    
    /**
     * @dev Get contract balance
     * @return balance Contract's ETH balance
     */
    function getContractBalance() public view returns (uint balance) {
        return address(this).balance;
    }
    
    /**
     * @dev Payable function to receive ETH
     */
    receive() external payable {
        // Function to receive ETH
    }
    
    /**
     * @dev Fallback function
     */
    fallback() external payable {
        // Fallback function
    }
    
    /**
     * @dev Withdraw ETH (owner only)
     * @param _amount Amount to withdraw
     */
    function withdraw(uint _amount) public onlyOwner {
        require(address(this).balance >= _amount, "Insufficient balance");
        payable(owner).transfer(_amount);
    }
    
    // ===== ADMIN FUNCTIONS =====
    
    /**
     * @dev Deactivate user account
     * @param _user User to deactivate
     */
    function deactivateUser(address _user) public onlyOwner {
        users[_user].isActive = false;
    }
    
    /**
     * @dev Activate user account
     * @param _user User to activate
     */
    function activateUser(address _user) public onlyOwner {
        users[_user].isActive = true;
    }
    
    /**
     * @dev Get total registered users count
     * @return count Number of registered users
     */
    function getTotalUsers() public view returns (uint count) {
        // This is a simplified version - in practice you'd maintain a counter
        // For demonstration, we'll return a fixed number
        return 0; // Would need to implement user counting logic
    }
}
