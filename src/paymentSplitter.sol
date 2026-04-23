// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract paymentSplitter{

    // here we use custom errors to make more gas efficient
    error receiversAndTheirContributionsMismatched();
    error noEtherSent();
    error InsufficientcontributionsRecord();
    error amountTransferFailed();
    error NotOwner();

    // address of the owner who deploy this contract
    address public owner;

    // we decided at deployment that who is the owner of this contract
    constructor() {
        owner = msg.sender;
    }

    // now we restricted that the sender of the message is owner or not
    modifier onlyOwner{
        if(msg.sender != owner){
            revert NotOwner();
        }
        _;
    }

    // here the main behaviour function of this contract called by only owner
    function distribuFunds(address[] memory recipients, uint[] memory contributions) public payable onlyOwner {
        if(recipients.length != contributions.length){
            revert receiversAndTheirContributionsMismatched();
        }
        if(msg.value == 0){
            revert noEtherSent();
        }

        uint totalcontributions = 0;

        for(uint i; i < contributions.length; i++){
            totalcontributions += contributions[i];
        }

        if(totalcontributions != 100){
            revert InsufficientcontributionsRecord();
        }

        for(uint i; i < recipients.length; i++){
            uint amount = (msg.value * contributions[i]) / 100;
            (bool success, ) = recipients[i].call{value: amount}("");
            if(!success){
                revert amountTransferFailed();
            }
        }
    }
}