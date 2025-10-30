Here is a comprehensive README for the **`SimpleCounter`** smart contract.

<img width="1878" height="913" alt="Screenshot 2025-10-30 121929" src="https://github.com/user-attachments/assets/4d58b9bd-3532-40ac-a90a-402a916053a4" />



## 📄 README: SimpleCounter Smart Contract

## Here is the successfully deployed smart-contract link-https://celo.blockscout.com/address/0x5daB0F2831A289cA9191423A34d401c3C76b9E4D

### 🚀 Overview

The **SimpleCounter** is a foundational Solidity smart contract designed to demonstrate basic blockchain state management. It allows users to **read** the current state (a numerical count) and **modify** the state by incrementing the count.

This contract serves as an excellent starting point for understanding how to define **state variables** and **public functions** on the Ethereum Virtual Machine (EVM).

-----

### ⚙️ Contract Details

| Feature | Description |
| :--- | :--- |
| **Contract Name** | `SimpleCounter` |
| **Solidity Version** | `^0.8.0` (Compiler version 0.8.0 or higher) |
| **License** | MIT |
| **Purpose** | Store, retrieve, and increment a single integer value on the blockchain. |

-----

### 💾 State Variables

The contract maintains a single piece of data permanently stored on the blockchain:

| Variable | Type | Visibility | Initial Value | Description |
| :--- | :--- | :--- | :--- | :--- |
| `count` | `uint256` | `public` | `0` | An unsigned integer (256-bit) representing the current count. The `public` keyword automatically creates a **getter function** named `count()`. |

-----

### 🔑 Functions

The contract exposes two public functions for interaction: one for reading state and one for changing state.

#### 1\. `getCount()`

  * **Type:** `view` (Read-Only)
  * **Visibility:** `public`
  * **Description:** Retrieves the current value of the `count` state variable.
  * **Gas Cost:** This is a **read-only** function, meaning it does not modify the blockchain state. It can be executed locally (off-chain) by an Ethereum node and costs **zero gas** to call.
  * **Returns:** `uint256` - The current value of the count.

<!-- end list -->

```solidity
function getCount() public view returns (uint256)
```

#### 2\. `increment()`

  * **Type:** State-Changing
  * **Visibility:** `public`
  * **Description:** Increases the value of the `count` state variable by exactly **1**.
  * **Gas Cost:** This function modifies the blockchain state, requiring a transaction to be mined. It will consume **gas** (transaction fees).
  * **Returns:** None.

<!-- end list -->

```solidity
function increment() public
```

-----

### 🛠️ How to Deploy and Interact

You can deploy and interact with this contract using several tools:

1.  **Remix IDE:**

      * Copy and paste the code into a new Solidity file (`SimpleCounter.sol`).
      * Compile the code using a matching **Solidity compiler (e.g., 0.8.19)**.
      * Deploy the contract on a testnet (like Sepolia) or a local development environment (like **Remix VM**).
      * Use the deployed contract interface to call `getCount()` (read) and `increment()` (write).

2.  **Hardhat/Foundry:**

      * Set up a local development environment.
      * Write a deployment script to deploy the contract.
      * Use the built-in console or scripts to call the functions and verify the count changes.

-----

### ⚖️ License

This project is licensed under the **MIT License**. You are free to use, modify, and distribute this code.

```
// SPDX-License-Identifier: MIT
```

-----

Would you like to explore how to **add an owner** to this contract so only one specific wallet can call the `increment` function?
