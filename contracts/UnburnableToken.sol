// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title UnburnableToken
 * @dev Base Documentation Minimal Tokens Exercise Implementation
 * @notice A minimal token contract with claim and safe transfer functionality
 */
contract UnburnableToken {
    
    // Custom errors
    error TokensClaimed();
    error AllTokensClaimed();
    error UnsafeTransfer(address _address);
    
    // Storage variables
    mapping(address => uint256) public balances;
    uint256 public totalSupply;
    uint256 public totalClaimed;
    
    // Track which addresses have already claimed tokens
    mapping(address => bool) private hasClaimed;
    
    // Constants
    uint256 public constant CLAIM_AMOUNT = 1000;
    uint256 public constant INITIAL_SUPPLY = 100_000_000;
    
    /**
     * @dev Constructor sets the total supply to 100,000,000 tokens
     */
    constructor() {
        totalSupply = INITIAL_SUPPLY;
        totalClaimed = 0;
    }
    
    /**
     * @dev Claim function - allows any wallet that hasn't claimed before to claim 1000 tokens
     * Reverts if:
     * - Wallet has already claimed tokens (TokensClaimed)
     * - All tokens have been distributed (AllTokensClaimed)
     */
    function claim() public {
        // Check if all tokens have been claimed
        if (totalClaimed >= totalSupply) {
            revert AllTokensClaimed();
        }
        
        // Check if this address has already claimed
        if (hasClaimed[msg.sender]) {
            revert TokensClaimed();
        }
        
        // Mark this address as having claimed
        hasClaimed[msg.sender] = true;
        
        // Add tokens to the sender's balance
        balances[msg.sender] += CLAIM_AMOUNT;
        
        // Update total claimed
        totalClaimed += CLAIM_AMOUNT;
    }
    
    /**
     * @dev Safe transfer function - transfers tokens from sender to _to address
     * Only transfers if:
     * - _to is not the zero address
     * - _to has a balance of greater than zero Base Sepolia Eth
     * @param _to The address to transfer tokens to
     * @param _amount The amount of tokens to transfer
     */
    function safeTransfer(address _to, uint256 _amount) public {
        // Check if _to is not the zero address
        if (_to == address(0)) {
            revert UnsafeTransfer(_to);
        }
        
        // Check if _to has a balance of greater than zero Base Sepolia Eth
        if (_to.balance == 0) {
            revert UnsafeTransfer(_to);
        }
        
        // Check if sender has enough tokens
        require(balances[msg.sender] >= _amount, "Insufficient balance");
        
        // Transfer tokens
        balances[msg.sender] -= _amount;
        balances[_to] += _amount;
    }
    
    /**
     * @dev Get the balance of a specific address
     * @param _address The address to check the balance for
     * @return The balance of the address
     */
    function getBalance(address _address) public view returns (uint256) {
        return balances[_address];
    }
    
    /**
     * @dev Check if an address has claimed tokens
     * @param _address The address to check
     * @return True if the address has claimed, false otherwise
     */
    function hasAddressClaimed(address _address) public view returns (bool) {
        return hasClaimed[_address];
    }
    
    /**
     * @dev Get the remaining tokens available for claiming
     * @return The number of tokens still available for claiming
     */
    function getRemainingTokens() public view returns (uint256) {
        return totalSupply - totalClaimed;
    }
    
    /**
     * @dev Get the number of addresses that can still claim tokens
     * @return The number of addresses that can still claim
     */
    function getRemainingClaims() public view returns (uint256) {
        return getRemainingTokens() / CLAIM_AMOUNT;
    }
}
