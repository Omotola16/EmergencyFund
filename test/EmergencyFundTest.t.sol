// SPDX-License-Identifier: MIT
pragma solidity ^0.8.33;

import {Test} from "forge-std/Test.sol";
import {EmergencyFund} from "../src/EmergencyFund.sol";

contract EmergencyFundTest is Test {
    EmergencyFund emergencyFund;

    function setUp() public {
        emergencyFund = new EmergencyFund();

   }

   function testDonationWorks() public {
        vm.deal(address(1), 1 ether);

        vm.prank(address(1));
        emergencyFund.donate{value: 1 ether}();

        assertEq(address(emergencyFund).balance, 1 ether);
   }

   function testCannotDonateZero() public {
        vm.expectRevert();
        emergencyFund.donate{value: 0}();
    
   }

  function testOwnerCanAddHospital() public {
    address hospital = address(1);
    
    emergencyFund.addHospital(hospital);

    assertTrue(emergencyFund.hospitals(hospital));

  }

  function testNonOwnerCannotAddHospital() public {
    address hospital = address(1);
    
    vm.prank(address(2));

    vm.expectRevert("Not owner");

    emergencyFund.addHospital(hospital);

  }

  function testOwnerCanVerifyDoctor() public {
    address doctor = address(1);

    emergencyFund.verifyDoctor(doctor);

    assertTrue(emergencyFund.doctors(doctor));

  }

  function testNonOwnerCannotVerifyDoctor() public {
    address doctor = address(1);

    vm.prank(address(2));

    vm.expectRevert("Not owner");

    emergencyFund.verifyDoctor(doctor);

  }

  function testHospitalCanCreateRequest() public {
    address hospital = address(1);

    emergencyFund.addHospital(hospital);

    vm.prank(hospital);

    emergencyFund.createEmergencyRequest(
        "PATIENT001",
        1 ether

    );

    assertEq(emergencyFund.requestCount(), 1);

  }

   function testNonHospitalCannotCreateRequest() public {
    vm.prank(address(2));

    vm.expectRevert("Not hospital");

    emergencyFund.createEmergencyRequest(
        "PATIENT001",
        1 ether

    );
   }

   function testCannotCreateRequestWithZeroAmount() public {
    address hospital = address(1);

    emergencyFund.addHospital(hospital);

    vm.prank(hospital);

    vm.expectRevert("Invalid amount");

    emergencyFund.createEmergencyRequest(

        "PATIENT001",
        0

    );
   }

   function testDoctorCanApproveRequest() public {
     address hospital = address(1);
     address doctor = address(2);

     // Setup
     emergencyFund.addHospital(hospital);
     emergencyFund.verifyDoctor(doctor);

     // Create request
    vm.prank(hospital);
    emergencyFund.createEmergencyRequest("PATIENT001", 1 ether);

     // Approve request
     vm.prank(doctor);
     emergencyFund.approveRequest(1);

    (,,,,uint256 approvalCount, ) = emergencyFund.requests(1);

 assertEq(approvalCount, 1);

 }

    function testNonDoctorCannotApproveRequest() public {
        address hospital = address(1);
        address randomUser = address(3);

        emergencyFund.addHospital(hospital);

        vm.prank(hospital);
        emergencyFund.createEmergencyRequest("PATIENT001", 1 ether);

        vm.prank(randomUser);
        vm.expectRevert("Not doctor");

        emergencyFund.approveRequest(1);

    }

    function testDoctorCannotApproveTwice() public {
      address hospital = address(1);
      address doctor = address(2);

      emergencyFund.addHospital(hospital);
      emergencyFund.verifyDoctor(doctor);

      vm.prank(hospital);
      emergencyFund.createEmergencyRequest("PATIENT001", 1 ether);

      vm.prank(doctor);
      emergencyFund.approveRequest(1);

      vm.expectRevert("Already approved");

      vm.prank(doctor);
      emergencyFund.approveRequest(1);

    }

    function testReleaseFundsSuccessfully() public {
    address hospital = address(1);
    address doctor1 = address(2);
    address doctor2 = address(3);

    // Setup
    emergencyFund.addHospital(hospital);
    emergencyFund.verifyDoctor(doctor1);
    emergencyFund.verifyDoctor(doctor2);

    // Fund contract
    vm.deal(address(this), 2 ether);
    emergencyFund.donate{value: 2 ether}();

    // Create request
    vm.prank(hospital);
    emergencyFund.createEmergencyRequest("PATIENT001", 1 ether);

    // Approvals
    vm.prank(doctor1);
    emergencyFund.approveRequest(1);

    vm.prank(doctor2);
    emergencyFund.approveRequest(1);

    // Release funds
    emergencyFund.releaseFunds(1);

    // Check funded = true
    (, , , , , bool funded) = emergencyFund.requests(1);
    assertTrue(funded);

    // Check hospital received ETH
    assertEq(hospital.balance, 1 ether);
}

function testCannotReleaseWithoutEnoughApprovals() public {
    address hospital = address(1);
    address doctor = address(2);

    emergencyFund.addHospital(hospital);
    emergencyFund.verifyDoctor(doctor);

    vm.prank(hospital);
    emergencyFund.createEmergencyRequest("PATIENT001", 1 ether);

    vm.prank(doctor);
    emergencyFund.approveRequest(1);

    vm.expectRevert("Not enough approvals");

    emergencyFund.releaseFunds(1);
}

function testCannotReleaseTwice() public {
    address hospital = address(1);
    address doctor1 = address(2);
    address doctor2 = address(3);

    emergencyFund.addHospital(hospital);
    emergencyFund.verifyDoctor(doctor1);
    emergencyFund.verifyDoctor(doctor2);

    vm.deal(address(this), 2 ether);
    emergencyFund.donate{value: 2 ether}();

    vm.prank(hospital);
    emergencyFund.createEmergencyRequest("PATIENT001", 1 ether);

    vm.prank(doctor1);
    emergencyFund.approveRequest(1);

    vm.prank(doctor2);
    emergencyFund.approveRequest(1);

    // First release
    emergencyFund.releaseFunds(1);

    // Second attempt should fail
    vm.expectRevert("Already funded");

    emergencyFund.releaseFunds(1);
}

}