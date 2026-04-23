// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {paymentSplitter} from "../src/paymentSplitter.sol";

contract paysplitTest is Test {
    paymentSplitter public splitter;

    function setUp() public {
        splitter = new paymentSplitter();
    }

    function testDistributeFunds() public {
        address[] memory recipients = new address[](3);
        recipients[0] = address(vm.addr(1));
        recipients[1] = address(vm.addr(2));
        recipients[2] = address(vm.addr(3));
        uint[] memory contributions = new uint[](3);
        contributions[0] = 50;
        contributions[1] = 30;
        contributions[2] = 20;
        uint initialBalance1 = recipients[0].balance;
        uint initialBalance2 = recipients[1].balance;
        uint initialBalance3 = recipients[2].balance;
        vm.prank(splitter.owner());
        splitter.distribuFunds{value: 1 ether}(recipients, contributions);
        assertEq(recipients[0].balance, initialBalance1 + 0.5 ether);
        assertEq(recipients[1].balance, initialBalance2 + 0.3 ether);
        assertEq(recipients[2].balance, initialBalance3 + 0.2 ether);
    }
}