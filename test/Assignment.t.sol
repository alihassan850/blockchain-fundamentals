// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import "../src/Assignment.sol";

contract AssignmentTest is Test {
    function testStateTransition() public {
        EthereumStateDemo d = new EthereumStateDemo();
        address alice = makeAddr("alice");
        vm.prank(alice); d.increment();
        assertEq(d.counters(alice),1);
        assertEq(d.counters(address(this)),0);
    }
}
