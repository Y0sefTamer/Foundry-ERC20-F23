// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {Script} from "forge-std/Script.sol";
import {OurToken} from "../src/OurToken.sol";

contract DeployOurToken is Script {
    uint256 public constant INITIAL_SUPPLY = 1000000 * 10 ** 18;
    function run() external returns (OurToken) {
        vm.startBroadcast();
        OurToken ourToken = new OurToken();
        vm.stopBroadcast();
        return ourToken;
    }
}
