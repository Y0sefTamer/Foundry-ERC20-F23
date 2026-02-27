// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {Test, console} from "forge-std/Test.sol";
import {DeployOurToken} from "../script/DeployOurToken.s.sol";
import {OurToken} from "../src/OurToken.sol";

contract OurTokenTest is Test {
    OurToken public ourToken;
    DeployOurToken public deployer;
    uint256 constant START_BALANCE = 100 ether;

    address bob = makeAddr("bob");
    address alice = makeAddr("alice");

    function setUp() public {
        deployer = new DeployOurToken();
        ourToken = deployer.run();

        vm.deal(bob, 1 ether); // Giving some initial balance to user1 for transactions
        vm.deal(alice, 1 ether); // Giving some initial balance to user2 for transactions

    }

    function testInitialSupply() public view {
        uint256 expectedSupply = 1000000 * 10 ** ourToken.decimals();
        assertEq(ourToken.totalSupply(), expectedSupply);
    }


    function testTransfer() public {
        uint256 transferAmount = 50 * 10 ** ourToken.decimals();
        vm.prank(bob);
        ourToken.transfer(alice, transferAmount);

        assertEq(ourToken.balanceOf(bob), 50 * 10 ** ourToken.decimals());
        assertEq(ourToken.balanceOf(alice), transferAmount);
    }


    function testAllowancesWork() public {
        uint256 initialAllowance = 1000;

        // Bob approves Alice to spend 1000 tokens.
        vm.prank(bob);
        ourToken.approve(alice, initialAllowance);

        uint256 transferAmount = 500;

        vm.prank(alice);
        ourToken.transferFrom(bob, alice, transferAmount);
    }

    function testTransferFrom() public {
    uint256 amount = 500 * 10 ** 18; // Example amount
    vm.prank(bob);
    ourToken.approve(alice, amount);

    vm.prank(alice);
    ourToken.transferFrom(bob, alice, amount);

    assertEq(ourToken.balanceOf(alice), amount);
    assertEq(ourToken.allowance(bob, alice), 0);
}

function testFailTransferExceedsBalance() public {
    uint256 amount = deployer.INITIAL_SUPPLY() + 1;
    vm.expectRevert();
    vm.prank(bob);
    ourToken.transfer(alice, amount); // This should fail
}

function testFailApproveExceedsBalance() public {
    uint256 amount = deployer.INITIAL_SUPPLY() + 1;
    vm.expectRevert();
    vm.prank(bob);
    ourToken.approve(alice, amount); // This should fail
}
}
