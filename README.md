# Foundry-ERC20-F23

Foundry-ERC20-F23 is a simple ERC20 token implementation built using Foundry.

This project demonstrates how to write, test, and deploy an ERC20 smart contract on Ethereum-compatible networks using Solidity and Foundry.

---

## Tech Stack

- Solidity  
- Foundry  
- Forge  
- Anvil  

---

## Project Structure
Foundry-ERC20-F23/
│
├── src/ # Smart contracts
├── test/ # Unit tests
├── script/ # Deployment scripts
├── lib/ # Dependencies
└── foundry.toml # Configuration file


---

## Installation

### Install Foundry (if not installed)

```bash
curl -L https://foundry.paradigm.xyz | bash
foundryup

Clone the Repository
git clone https://github.com/your-username/Foundry-ERC20-F23.git
cd Foundry-ERC20-F23
Install Dependencies
forge install
Build
forge build
Run Tests
forge test
Deploy Locally
Start Anvil
anvil
Deploy the Contract
forge script script/Deploy.s.sol --broadcast --rpc-url http://127.0.0.1:8545
```
Purpose

This project was built for learning and practicing:

ERC20 Standard

Smart Contract Testing

Deployment using Foundry

License

MIT
