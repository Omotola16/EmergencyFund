# Decentralized Emergency Medical Assistance Fund

## Overview

The Decentralized Emergency Medical Assistance Fund is a blockchain-based crowdfunding platform for Teaching Hospitals like LASUTH, designed to provide transparent and secure financial support for medical emergencies.

The system allows donors to contribute funds, verified medical professionals to validate emergency requests, and approved hospitals to receive payments directly once sufficient approvals have been obtained.

By leveraging smart contracts, the platform promotes transparency, accountability, and trust in emergency medical fundraising.

---

## Problem Statement

Many individuals, in this part of the world, that face medical emergencies struggle to access immediate financial assistance. Traditional fundraising systems often suffer from:

* Lack of transparency
* Misuse of donated funds
* Slow approval processes
* Limited donor trust

Families of these individuals, most times, begin fundraising after emergency has occured, which may be too late. 

Also, most patients do not have health insurance to help them in emergency cases.

## Solution

A community-funded emergency pool where donors contribute before emergencies occur. 

This project addresses these challenges by ensuring that funds are released only after verification and approval by authorized medical personnel and are sent directly to registered hospitals.

---

## Features

### Donation System

Users can donate Ether to support emergency medical cases.

### Hospital Registration

The contract owner can register hospitals that are eligible to receive emergency funds.

### Doctor Verification

The contract owner can verify doctors who are authorized to approve emergency requests.

### Emergency Request Creation

Patients or authorized representatives can create medical assistance requests.

### Request Approval

Verified doctors can review and approve emergency requests.

### Fund Release

Funds are released directly to registered hospitals after the required number of approvals has been reached.

---

## Smart Contract Functions

### donate()

Allows users to donate Ether to the emergency assistance fund.

### addHospital(address hospital)

Registers a hospital that can receive approved medical funds.

### verifyDoctor(address doctor)

Verifies a doctor and grants approval privileges.

### createEmergencyRequest(...)

Creates a new emergency funding request.

### approveRequest(...)

Allows a verified doctor to approve an emergency request.

### releaseFunds(...)

Transfers approved funds directly to the designated hospital once approval requirements are satisfied.

---

## Security Measures

* Owner-only hospital registration
* Owner-only doctor verification
* Direct transfer of funds to hospitals
* Approval requirements before fund release
* Prevention of unauthorized approvals
* Prevention of duplicate approvals
* Validation checks using require statements

## Workflow

1. Donors contribute funds through donate().
2. The owner registers hospitals using addHospital().
3. The owner verifies doctors using verifyDoctor().
4. A medical emergency request is created.
5. Verified doctors review and approve the request.
6. Once the minimum approval requirement is met, funds are released directly to the designated hospital.
---

## Project Structure

```text
src/
│
├── EmergencyFund.sol

test/
│
├── EmergencyFundTest.t.sol

script/
│
├── DeployEmergencyFund.s.sol

README.md
foundry.toml
```

---

## Installation

Clone the repository:

```bash
git clone <repository-url>
```

Navigate into the project:

```bash
cd Decentralized-Emergency-Medical-Assistance-Fund
```

Install dependencies:

```bash
forge install
```

---

## Compilation

Compile the contracts:

```bash
forge build
```

---

## Testing

Run all tests:

```bash
forge test
```

Generate test coverage:

```bash
forge coverage
```

---

## Deployment

Deploy using the Foundry deployment script:

```bash
forge script script/DeployEmergencyFund.s.sol
```

For testnet deployment:

```bash
forge script script/DeployEmergencyFund.s.sol --rpc-url <RPC_URL> --private-key <PRIVATE_KEY> --broadcast
```

---

## Future Improvements

* Multi-signature governance
* Hospital reputation system
* Donation tracking dashboard
* Emergency request categories
* Cross-chain support
* Enhanced reporting and analytics

---

## Author

Omotola Olayiwola-Olosun

---

## License

MIT
