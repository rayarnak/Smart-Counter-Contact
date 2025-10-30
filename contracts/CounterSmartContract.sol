// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title SimpleCounter
 * @dev A basic contract to store and increment a single integer value.
 */
contract SimpleCounter {
    // State Variable
    // This variable's value is permanently stored on the blockchain.
    uint256 public count = 0;

    /**
     * @notice Allows anyone to view the current count.
     * @dev The 'view' keyword means this function doesn't change the state
     * of the blockchain and costs no gas to execute off-chain.
     * @return The current value of the count.
     */
    function getCount() public view returns (uint256) {
        return count;
    }

    /**
     * @notice Increments the count by one.
     * @dev This is a state-changing function and requires a transaction fee (gas)
     * to execute on the blockchain.
     */
    function increment() public {
        count = count + 1;
    }
}
