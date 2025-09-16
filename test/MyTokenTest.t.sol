//SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {Test} from "forge-std/Test.sol";
import {DeployMyToken} from "script/DeployMytoken.s.sol";
import {MyToken} from "src/MyToken.sol";

contract MyTokenTest is Test {
    MyToken public myToken;
    DeployMyToken public deployer;
    address Ada = makeAddr("Ada");
    address Tolani = makeAddr("Tolani");

    uint256 public constant STARTING_BALANCE = 100 ether;

    function setUp() public {
        deployer = new DeployMyToken();
        myToken = deployer.run();

        vm.prank(address(msg.sender));
        myToken.transfer(Ada, STARTING_BALANCE);
    }

    function testAdaBalance() public view {
        assertEq(STARTING_BALANCE, myToken.balanceOf(Ada));
    }

    function testAllowanceWorks() public {
        uint256 initialAllowance = 50 ether;
        uint256 transferAmount = 20 ether;

        // Step 1: Ada approves Tolani to spend `initialAllowance` tokens
        // Ada.approve(Tolani, initialAllowance)
        vm.prank(Ada);
        myToken.approve(Tolani, initialAllowance);

        // Step 2: Tolani calls transferFrom(Ada → Tolani, transferAmount)
        vm.prank(Tolani);
        myToken.transferFrom(Ada, Tolani, transferAmount);

        // Step 3: Assertions
        // Ada’s balance should decrease by transferAmount
        assertEq(myToken.balanceOf(Ada), STARTING_BALANCE - transferAmount);
        // Tolani’s balance should increase by transferAmount
        assertEq(myToken.balanceOf(Tolani), transferAmount);
        // Allowance left = initialAllowance - transferAmount
        assertEq(
            myToken.allowance(Ada, Tolani),
            initialAllowance - transferAmount
        );
    }

    function testTransferFromFailsIfExceedsAllowance() public {
        uint256 initialAllowance = 50;
        uint256 transferAmount = 60; // more than allowance

        // Step 1: Ada approves Tolani
        vm.prank(Ada);
        myToken.approve(Tolani, initialAllowance);

        // Step 2: Expect a revert
        vm.prank(Tolani);
        vm.expectRevert();
        myToken.transferFrom(Ada, Tolani, transferAmount);
    }

    // --- Token Metadata Tests ---

    function testTokenMetadata() public view {
        assertEq(myToken.name(), "MyToken");
        assertEq(myToken.symbol(), "MT");
        assertEq(myToken.decimals(), 18);
    }

    // --- Direct Transfer Tests ---

    function testTransferUpdatesBalances() public {
        uint256 transferAmount = 10 ether;

        vm.prank(Ada);
        myToken.transfer(Tolani, transferAmount);

        assertEq(myToken.balanceOf(Ada), STARTING_BALANCE - transferAmount);
        assertEq(myToken.balanceOf(Tolani), transferAmount);
    }

    function testTransferFailsIfInsufficientBalance() public {
        uint256 transferAmount = STARTING_BALANCE + 1 ether;

        vm.prank(Ada);
        vm.expectRevert();
        myToken.transfer(Tolani, transferAmount);
    }

    // --- Edge Case Tests ---

    function testApproveOverridesAllowance() public {
        vm.prank(Ada);
        myToken.approve(Tolani, 50 ether);

        vm.prank(Ada);
        myToken.approve(Tolani, 80 ether);

        assertEq(myToken.allowance(Ada, Tolani), 80 ether);
    }

    function testZeroTransferSucceeds() public {
        vm.prank(Ada);
        myToken.transfer(Tolani, 0);

        assertEq(myToken.balanceOf(Ada), STARTING_BALANCE);
        assertEq(myToken.balanceOf(Tolani), 0);
    }

    function testTransferToZeroAddressReverts() public {
        vm.prank(Ada);
        vm.expectRevert();
        myToken.transfer(address(0), 10 ether);
    }
}
