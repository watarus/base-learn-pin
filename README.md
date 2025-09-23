# Base Documentation Exercise Contracts

A comprehensive collection of Solidity smart contracts implementing all 13 Base Documentation learning exercises, featuring array manipulation, storage optimization, control structures, inheritance, token development, and more.

## Overview

This project implements all Base Documentation exercise contracts demonstrating various Solidity concepts including:
- Control Structures
- Storage Optimization
- Arrays and Mappings
- Structs and Inheritance
- Error Handling
- Token Development (ERC-20, ERC-721)
- Contract Interactions

## Project Structure

```
├── contracts/
│   ├── ArraysExercise.sol          # Arrays Exercise
│   ├── ControlStructures.sol       # Control Structures Exercise
│   ├── EmployeeStorage.sol         # Storage Exercise
│   ├── FavoriteRecords.sol         # Mappings Exercise
│   ├── GarageManager.sol           # Structs Exercise
│   ├── Employee.sol                # Inheritance Exercise (Abstract)
│   ├── Salaried.sol                # Inheritance Exercise
│   ├── Hourly.sol                  # Inheritance Exercise
│   ├── Manager.sol                 # Inheritance Exercise
│   ├── Salesperson.sol             # Inheritance Exercise
│   ├── EngineeringManager.sol      # Inheritance Exercise
│   ├── InheritanceSubmission.sol   # Inheritance Exercise Submission
│   ├── ImportsExercise.sol         # Imports Exercise
│   ├── ErrorTriageExercise.sol     # Error Triage Exercise
│   ├── AddressBook.sol             # New Keyword Exercise
│   ├── AddressBookFactory.sol      # New Keyword Exercise
│   ├── UnburnableToken.sol         # Minimal Tokens Exercise
│   ├── WeightedVoting.sol          # ERC-20 Tokens Exercise
│   ├── HaikuNFT.sol                # ERC-721 Tokens Exercise
│   └── SillyStringUtils.sol        # Library for Imports Exercise
├── scripts/
│   ├── deploy.js                   # Deploy all contracts
│   └── test-official.js            # Test against official test contracts
└── hardhat.config.js
```

## Installation

1. Install dependencies:
```bash
npm install
```

2. Compile contracts:
```bash
npm run compile
```

3. Run tests:
```bash
npm test
```

## Deployment

### Base Sepolia Testnet

1. Copy `env.example` to `.env` and add your private key:
```bash
cp env.example .env
```

2. Get Base Sepolia test ETH from [Base Faucet](https://faucet.base.org)

3. Deploy all contracts to Base Sepolia:
```bash
npm run deploy
```


## Testing

After deployment, you can run local tests to verify your contracts:

```bash
npm test
```

This will run the included test suite to verify your contracts work correctly.

## Exercise Contract Submission

To submit your contracts for Base Documentation exercises and earn NFT badges:

1. Deploy your contracts to Base Sepolia testnet
2. Visit the [Base Documentation Exercise Contracts page](https://docs.base.org/learn/welcome)
3. Submit your deployed contract addresses for each exercise
4. Earn NFT badges for completed exercises

> **Note**: Each exercise requires a specific contract to be submitted. Check the individual exercise pages for submission requirements.

## デプロイ

### Base Sepoliaテストネット

1. `env.example`を`.env`にコピーして秘密鍵を追加:
```bash
cp env.example .env
```

2. [Base Faucet](https://faucet.base.org)からBase SepoliaテストETHを取得

3. Base Sepoliaにデプロイ:
```bash
npm run deploy
```


## Base Documentation

This project implements all exercises from the [Base Documentation](https://docs.base.org/learn/welcome) learning program. Each contract demonstrates specific Solidity concepts and can be submitted to earn NFT badges.

### Learning Resources

- [Base Documentation](https://docs.base.org/learn/welcome) - Complete learning guide
- [Exercise Contracts](https://docs.base.org/learn/welcome) - Submit your contracts to earn badges
- [Base Sepolia Faucet](https://faucet.base.org) - Get test ETH
- [Base Sepolia Explorer](https://sepolia.basescan.org) - View deployed contracts

## Contributing

This repository serves as a reference implementation for Base Documentation exercises. Feel free to:

- Fork this repository
- Use it as a starting point for your own implementations
- Submit issues or improvements
- Share your own solutions

## License

MIT License - feel free to use this code for learning and development.
