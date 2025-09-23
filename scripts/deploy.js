const hre = require("hardhat");
const fs = require('fs');
const path = require('path');

async function main() {
  console.log("🚀 Starting deployment of all Base Documentation Exercise contracts...");
  console.log("Network:", hre.network.name);
  console.log("=".repeat(60));

  const deployments = {};
  const contractNames = [
    "ArraysExercise",        // Deploying to a Testnet + Arrays
    "ControlStructures",     // Control Structures
    "EmployeeStorage",       // Storage
    "FavoriteRecords",       // Mappings
    "GarageManager",         // Structs
    "Salesperson",           // Inheritance - Salesperson
    "EngineeringManager",    // Inheritance - EngineeringManager
    "InheritanceSubmission", // Inheritance - Submission
    "ImportsExercise",       // Imports
    "ErrorTriageExercise",   // Errors
    "AddressBook",           // The "new" Keyword
    "AddressBookFactory",    // The "new" Keyword
    "UnburnableToken",       // Minimal Tokens
    "WeightedVoting",        // ERC-20 Tokens
    "HaikuNFT"               // ERC-721 Tokens
  ];

  for (const contractName of contractNames) {
    try {
      console.log(`\n📦 Deploying ${contractName}...`);
      
      // Get the contract factory
      const ContractFactory = await hre.ethers.getContractFactory(contractName);
      
      // Deploy the contract
      let contract;
      
      if (contractName === "Salesperson") {
        // Salesperson: hourly rate 20, id 55555, manager id 12345
        contract = await ContractFactory.deploy(55555, 12345, 20);
      } else if (contractName === "EngineeringManager") {
        // EngineeringManager: annual salary 200000, id 54321, manager id 11111
        contract = await ContractFactory.deploy(54321, 11111, 200000);
      } else if (contractName === "InheritanceSubmission") {
        // For InheritanceSubmission, we need the addresses of Salesperson and EngineeringManager
        // These should have been deployed earlier in the loop
        const salespersonAddress = deployments["Salesperson"];
        const engineeringManagerAddress = deployments["EngineeringManager"];
        
        if (!salespersonAddress || !engineeringManagerAddress) {
          throw new Error("Salesperson and EngineeringManager must be deployed before InheritanceSubmission");
        }
        
        // Extract address string from deployment object
        const salespersonAddr = typeof salespersonAddress === 'string' ? salespersonAddress : salespersonAddress.address;
        const engineeringManagerAddr = typeof engineeringManagerAddress === 'string' ? engineeringManagerAddress : engineeringManagerAddress.address;
        
        contract = await ContractFactory.deploy(salespersonAddr, engineeringManagerAddr);
      } else if (contractName === "EmployeeStorage") {
        // EmployeeStorage needs 4 arguments: shares, name, salary, idNumber
        contract = await ContractFactory.deploy(1000, "Pat", 50000, 112358132134);
      } else if (contractName === "AddressBook") {
        // AddressBook needs 1 argument: owner address
        const [deployer] = await hre.ethers.getSigners();
        contract = await ContractFactory.deploy(deployer.address);
      } else if (contractName === "HaikuNFT") {
        // HaikuNFT needs 2 arguments: name and symbol
        contract = await ContractFactory.deploy("HaikuNFT", "HAIKU");
      } else {
        contract = await ContractFactory.deploy();
      }
      
      // Wait for deployment to complete
      await contract.waitForDeployment();
      
      const contractAddress = await contract.getAddress();
      console.log(`  ✅ ${contractName} deployed to: ${contractAddress}`);
      
      // Store deployment info
      deployments[contractName] = {
        address: contractAddress,
        network: hre.network.name,
        timestamp: new Date().toISOString(),
        blockNumber: await hre.ethers.provider.getBlockNumber()
      };
      
      // Wait a bit between deployments
      await new Promise(resolve => setTimeout(resolve, 2000));
      
    } catch (error) {
      console.error(`  ❌ Failed to deploy ${contractName}:`, error.message);
      deployments[contractName] = {
        error: error.message,
        network: hre.network.name,
        timestamp: new Date().toISOString()
      };
    }
  }

  console.log("\n" + "=".repeat(60));
  console.log("📋 DEPLOYMENT SUMMARY");
  console.log("=".repeat(60));
  
  // Display summary
  for (const [contractName, info] of Object.entries(deployments)) {
    if (info.error) {
      console.log(`❌ ${contractName}: FAILED - ${info.error}`);
    } else {
      console.log(`✅ ${contractName}: ${info.address}`);
    }
  }

  // Save deployment info
  const deploymentInfo = {
    network: hre.network.name,
    timestamp: new Date().toISOString(),
    blockNumber: await hre.ethers.provider.getBlockNumber(),
    contracts: deployments
  };
  
  // Ensure deployments directory exists
  const deploymentsDir = path.join(__dirname, '..', 'deployments');
  if (!fs.existsSync(deploymentsDir)) {
    fs.mkdirSync(deploymentsDir, { recursive: true });
  }
  
  const filename = `deployments/all-contracts-${hre.network.name}.json`;
  fs.writeFileSync(filename, JSON.stringify(deploymentInfo, null, 2));
  
  console.log(`\n💾 Deployment info saved to: ${filename}`);
  
  // Display Base Sepolia Explorer links
  console.log("\n🔍 Base Sepolia Explorer Links:");
  console.log("=".repeat(60));
  for (const [contractName, info] of Object.entries(deployments)) {
    if (info.address && !info.error) {
      console.log(`${contractName}: https://sepolia.basescan.org/address/${info.address}`);
    }
  }
  
  console.log("\n🎉 All deployments completed!");
}

main()
  .then(() => process.exit(0))
  .catch((error) => {
    console.error(error);
    process.exit(1);
  });
