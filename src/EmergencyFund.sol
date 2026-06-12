// SPDX-License-Identifier: MIT
pragma solidity ^0.8.33;

contract EmergencyFund {
    struct EmergencyRequest {
        uint256 id;
        address hospital;
        string patientReference;
        uint256 amountNeeded;
        uint256 approvalCount;
        bool funded;
    }
    address public owner;
    uint256 public requestCount;
    uint256 public constant MIN_APPROVALS = 2;

    mapping(address => bool) public hospitals;
    mapping(address => bool) public doctors;

    mapping(uint256 => EmergencyRequest) public requests;

    mapping(uint256 => mapping(address => bool))
        public hasApproved;

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    modifier onlyHospital() {
        require(hospitals[msg.sender], "Not hospital");
        _;
    }

    modifier onlyDoctor() {
        require(doctors[msg.sender], "Not doctor");
        _;
    }
    
    constructor() {
        owner = msg.sender;
    }

// Anyone can donate to the emergency fund

    function donate() external payable {
       require(msg.value > 0, "Donation must be greater than 0");
        
 }

// Add a hospital to the system (only owner)

    function addHospital(address hospital) 
        external 
        onlyOwner
        
    {
        hospitals[hospital] = true;
    }    

// Verify Doctor (only owner)

    function verifyDoctor(address doctor) 
        external
        onlyOwner
    {
        doctors[doctor] = true;
    }

// Hospital can create an emergency request

    function createEmergencyRequest(
        string memory patientReference,
        uint256 amountNeeded

    )
        external
        onlyHospital
    {
        
        require(amountNeeded > 0, "Invalid amount");

        requestCount++;

        requests[requestCount] = EmergencyRequest({
            id: requestCount,
            hospital: msg.sender,
            patientReference: patientReference,
            amountNeeded: amountNeeded,
            approvalCount: 0,
            funded: false

        });
    }

// Doctor can approve an emergency request

    function approveRequest(uint256 requestId)
        external
        onlyDoctor
    {
        EmergencyRequest storage request = requests[requestId];
        
        require(request.id != 0, "Request does not exist");
        require(!request.funded, "Already funded");
        require(!hasApproved[requestId][msg.sender], "Already approved");

        hasApproved[requestId][msg.sender] = true;
        request.approvalCount++;
        
    }

// Funds can be released to the hospital once minimum approvals are met

    function releaseFunds(uint256 requestId) external {
       EmergencyRequest storage request = requests[requestId];

       require(request.id != 0, "Request does not exist");
       require(!request.funded, "Already funded");
       require(request.approvalCount >= MIN_APPROVALS, "Not enough approvals");
       require(address(this).balance >= request.amountNeeded, "Insufficient funds");

       request.funded = true;

       (bool success, ) = payable(request.hospital).call{
              value: request.amountNeeded
       }("");

       require(success, "Transfer failed");

    }       
}
      