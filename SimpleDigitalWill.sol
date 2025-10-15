// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SimpleDigitalWill {
    // ✅ Correct checksummed Ethereum addresses
    address public owner = 0xAb8483F64d9C6d1EcF9b849Ae677dD3315835cb2; // Replace with your address
    address public beneficiary = 0xCA35b7d915458EF540aDe6068dFe2F44E8fa733c; // Replace with your beneficiary

    // ✅ Unix timestamp for a future date (e.g., Jan 1, 2026)
    uint256 public unlockTime = 1767225600;

    bool public executed = false;

    modifier onlyOwner() {
        require(msg.sender == owner, "Not the owner");
        _;
    }

    modifier notExecuted() {
        require(!executed, "Already executed");
        _;
    }

    // ✅ Accept ETH deposits
    receive() external payable {}

    // ✅ Execute will after unlockTime
    function executeWill() public notExecuted {
        require(block.timestamp >= unlockTime, "Too early");
        require(address(this).balance > 0, "No funds to transfer");

        executed = true;
        payable(beneficiary).transfer(address(this).balance);
    }

    // ✅ Emergency: Owner can withdraw before execution
    function emergencyWithdraw() public onlyOwner notExecuted {
        executed = true;
        payable(owner).transfer(address(this).balance);
    }
}
