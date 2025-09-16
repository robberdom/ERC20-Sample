# ERC20 Tokens with Foundry

This project demonstrates two implementations of ERC20 tokens using [Foundry](https://book.getfoundry.sh/):  

1. **MyToken.sol** – A standard ERC20 token that inherits from OpenZeppelin’s ERC20 implementation.  
2. **ManualToken.sol** – A custom ERC20-like token with the core logic written manually (without using OpenZeppelin).  

---

## 🚀 Features
- ERC20 token built with OpenZeppelin (`MyToken.sol`).
- Manually implemented ERC20-style token (`ManualToken.sol`).
- Comprehensive test coverage for transfers, approvals, allowances, and reverts.
- Deployment script for `MyToken`.

---

## 📂 Project Structure
erc20-tokens/
├─ src/
│ ├─ MyToken.sol # ERC20 using OpenZeppelin
│ ├─ ManualToken.sol # Manual ERC20 implementation
├─ test/
│ ├─ MyToken.t.sol # Tests for MyToken
├─ script/
│ └─ DeployMyToken.s.sol # Deployment script for MyToken
├─ foundry.toml # Foundry config
└─ README.md
---

## 🛠 Built With
- [Solidity ^0.8.18](https://soliditylang.org/)
- [Foundry](https://book.getfoundry.sh/) – Smart contract development toolkit
- [OpenZeppelin Contracts](https://github.com/OpenZeppelin/openzeppelin-contracts) – Secure standard smart contracts

---

## ⚡ Getting Started

### Prerequisites
- Install [Foundry](https://book.getfoundry.sh/getting-started/installation)
- Install dependencies:
  ```bash
  forge install OpenZeppelin/openzeppelin-contracts

  Run Tests
  forge test -vv

✅ Tests

The test suite covers:

Initial balances after deployment

Transfers between accounts

Approvals and allowances

transferFrom behavior

Reverts on exceeding balances/allowances

📜 License

This project is licensed under the MIT License.
