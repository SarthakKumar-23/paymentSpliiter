// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script} from "forge-std/Script.sol";
import {paymentSplitter} from "../src/paymentSplitter.sol";

contract paySplitScript is Script {
    function run() public {
        vm.startBroadcast();
        paymentSplitter splitter = new paymentSplitter();
        address[] memory recipients = new address[](3);
        recipients[0] = address(vm.addr(1));
        recipients[1] = address(vm.addr(2));
        recipients[2] = address(vm.addr(3));
        uint[] memory contributions = new uint[](3);
        contributions[0] = 50;
        contributions[1] = 30;
        contributions[2] = 20;
        splitter.distribuFunds{value: 1 ether}(recipients, contributions);
        vm.stopBroadcast();
    }
}