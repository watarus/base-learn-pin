// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/utils/structs/EnumerableSet.sol";

/**
 * @title WeightedVoting
 * @dev Base Documentation ERC-20 Tokens Exercise Implementation
 * @notice A weighted voting system using ERC-20 tokens
 */
contract WeightedVoting is ERC20 {
    using EnumerableSet for EnumerableSet.AddressSet;
    
    // Constants
    uint256 public constant maxSupply = 1_000_000;
    uint256 public constant CLAIM_AMOUNT = 100;
    
    // Custom errors
    error TokensClaimed();
    error AllTokensClaimed();
    error NoTokensHeld();
    error QuorumTooHigh(uint256 quorum);
    error AlreadyVoted();
    error VotingClosed();
    
    // Vote enum
    enum Vote {
        AGAINST,
        FOR,
        ABSTAIN
    }
    
    // Issue struct - order must match documentation requirements
    struct Issue {
        EnumerableSet.AddressSet voters;
        string issueDesc;
        uint256 votesFor;
        uint256 votesAgainst;
        uint256 votesAbstain;
        uint256 totalVotes;
        uint256 quorum;
        bool passed;
        bool closed;
    }
    
    // Public getter struct for external access (matches test contract interface)
    struct ReturnableIssue {
        address[] voters;
        string issueDesc;
        uint256 votesFor;
        uint256 votesAgainst;
        uint256 votesAbstain;
        uint256 totalVotes;
        uint256 quorum;
        bool passed;
        bool closed;
    }
    
    // Storage variables
    mapping(address => bool) private hasClaimed;
    Issue[] private issues;
    uint256 public totalClaimed;
    
    /**
     * @dev Override totalSupply to match test contract interface
     * @return The total supply of tokens
     */
    function totalSupply() public view override returns (uint256) {
        return super.totalSupply();
    }
    
    /**
     * @dev Constructor initializes ERC-20 token and burns issues[0]
     */
    constructor() ERC20("WeightedVoting", "WV") {
        // Create and burn issues[0] as required
        // Create an empty issue first
        issues.push();
        // Then delete it to "burn" issues[0] - this sets it to default values but keeps the array element
        Issue storage burnedIssue = issues[0];
        delete burnedIssue.issueDesc;
        burnedIssue.votesFor = 0;
        burnedIssue.votesAgainst = 0;
        burnedIssue.votesAbstain = 0;
        burnedIssue.totalVotes = 0;
        burnedIssue.quorum = 0;
        burnedIssue.passed = false;
        burnedIssue.closed = true; // Mark as closed to indicate it's "burned"
    }
    
    /**
     * @dev Claim function - allows any wallet that hasn't claimed before to claim 100 tokens
     * Reverts if:
     * - Wallet has already claimed tokens (TokensClaimed)
     * - All tokens have been distributed (AllTokensClaimed)
     */
    function claim() public {
        // Check if this address has already claimed
        if (hasClaimed[msg.sender]) {
            revert TokensClaimed();
        }
        
        // Check if claiming would exceed max supply
        if (totalClaimed + CLAIM_AMOUNT > maxSupply) {
            revert AllTokensClaimed();
        }
        
        // Mark this address as having claimed
        hasClaimed[msg.sender] = true;
        
        // Mint new tokens to sender
        _mint(msg.sender, CLAIM_AMOUNT);
        
        // Update total claimed
        totalClaimed += CLAIM_AMOUNT;
    }
    
    /**
     * @dev Create a new issue for voting
     * @param _issueDesc Description of the issue
     * @param _quorum Number of votes needed to close the issue
     * @return The index of the newly created issue
     */
    function createIssue(string memory _issueDesc, uint256 _quorum) external returns (uint256) {
        // Check if user holds tokens
        if (balanceOf(msg.sender) == 0) {
            revert NoTokensHeld();
        }
        
        // Check if quorum is not greater than total supply
        if (_quorum > totalSupply()) {
            revert QuorumTooHigh(_quorum);
        }
        
        // Create new issue
        Issue storage newIssue = issues.push();
        newIssue.issueDesc = _issueDesc;
        newIssue.quorum = _quorum;
        newIssue.votesFor = 0;
        newIssue.votesAgainst = 0;
        newIssue.votesAbstain = 0;
        newIssue.totalVotes = 0;
        newIssue.passed = false;
        newIssue.closed = false;
        
        return issues.length - 1;
    }
    
    /**
     * @dev Get issue data by ID
     * @param _id The issue ID
     * @return issueData The complete issue data
     */
    function getIssue(uint256 _id) external view returns (ReturnableIssue memory issueData) {
        require(_id < issues.length, "Issue does not exist");
        
        Issue storage issue = issues[_id];
        
        // Convert EnumerableSet to array
        uint256 voterCount = issue.voters.length();
        address[] memory voters = new address[](voterCount);
        for (uint256 i = 0; i < voterCount; i++) {
            voters[i] = issue.voters.at(i);
        }
        
        return ReturnableIssue({
            voters: voters,
            issueDesc: issue.issueDesc,
            votesFor: issue.votesFor,
            votesAgainst: issue.votesAgainst,
            votesAbstain: issue.votesAbstain,
            totalVotes: issue.totalVotes,
            quorum: issue.quorum,
            passed: issue.passed,
            closed: issue.closed
        });
    }
    
    /**
     * @dev Vote on an issue
     * @param _issueId The issue ID to vote on
     * @param _vote The vote choice (AGAINST, FOR, or ABSTAIN)
     */
    function vote(uint256 _issueId, Vote _vote) public {
        require(_issueId < issues.length, "Issue does not exist");
        
        Issue storage issue = issues[_issueId];
        
        // Check if issue is closed
        if (issue.closed) {
            revert VotingClosed();
        }
        
        // Check if user has already voted
        if (issue.voters.contains(msg.sender)) {
            revert AlreadyVoted();
        }
        
        // Get user's token balance
        uint256 userBalance = balanceOf(msg.sender);
        require(userBalance > 0, "No tokens to vote with");
        
        // Add user to voters set
        issue.voters.add(msg.sender);
        
        // Add votes based on choice
        if (_vote == Vote.FOR) {
            issue.votesFor += userBalance;
        } else if (_vote == Vote.AGAINST) {
            issue.votesAgainst += userBalance;
        } else if (_vote == Vote.ABSTAIN) {
            issue.votesAbstain += userBalance;
        }
        
        // Update total votes
        issue.totalVotes += userBalance;
        
        // Check if quorum is reached
        if (issue.totalVotes >= issue.quorum) {
            issue.closed = true;
            
            // Check if more votes for than against
            if (issue.votesFor > issue.votesAgainst) {
                issue.passed = true;
            }
        }
        
        // Special case: if quorum is 0, close immediately
        if (issue.quorum == 0) {
            issue.closed = true;
            issue.passed = false;
        }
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
     * @dev Get the number of issues created
     * @return The number of issues
     */
    function getIssueCount() public view returns (uint256) {
        return issues.length;
    }
    
    /**
     * @dev Get the remaining tokens available for claiming
     * @return The number of tokens still available for claiming
     */
    function getRemainingTokens() public view returns (uint256) {
        return maxSupply - totalClaimed;
    }
    
    /**
     * @dev Get the number of addresses that can still claim tokens
     * @return The number of addresses that can still claim
     */
    function getRemainingClaims() public view returns (uint256) {
        return getRemainingTokens() / CLAIM_AMOUNT;
    }
}
