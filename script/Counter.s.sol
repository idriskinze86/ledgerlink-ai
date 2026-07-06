// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script} from "forge-std/Script.sol";
import {console} from "forge-std/console.sol";
import {LedgerLink} from "src/Counter.sol";

contract DeployLedgerLink is Script {
    function run() external {
        uint256 deployerPrivateKey = vm.envUint("DEPLOYER_PRIVATE_KEY");

        vm.startBroadcast(deployerPrivateKey);
        LedgerLink ledger = new LedgerLink();
        vm.stopBroadcast();

        console.log("----------------------------------------");
        console.log("BOT Chain Deployment Complete!");
        console.log("Contract Address:", address(ledger));
        console.log("----------------------------------------");
    }
}
