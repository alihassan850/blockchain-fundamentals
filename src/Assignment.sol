// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract EthereumStateDemo {
    mapping(address => uint256) public counters;
    event Incremented(address indexed account, uint256 value);
    function increment() external { emit Incremented(msg.sender, ++counters[msg.sender]); }
}
