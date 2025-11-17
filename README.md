# Micro-Loan Smart Contract

## Project Description

The Micro-Loan Smart Contract is a decentralized peer-to-peer lending platform built on Ethereum blockchain. This smart contract enables direct lending relationships between borrowers and lenders without intermediaries. Both parties can agree on loan terms including the principal amount, interest rate, and repayment due date. The contract automatically enforces the agreed terms and handles fund transfers securely.

The system eliminates the need for traditional financial institutions, reduces transaction costs, and provides transparency through blockchain technology. All loan agreements are immutable and publicly verifiable, ensuring trust between parties who may not know each other.

## Project Vision

Our vision is to democratize access to financial services by creating a trustless, transparent, and efficient micro-lending ecosystem. We aim to:

- **Financial Inclusion**: Provide lending opportunities to individuals who lack access to traditional banking services
- **Peer-to-Peer Economy**: Enable direct financial relationships without costly intermediaries
- **Transparency**: Leverage blockchain technology to create immutable, verifiable loan records
- **Global Access**: Allow cross-border lending without currency conversion complications
- **Trust Through Code**: Replace institutional trust with smart contract automation

We envision a future where anyone with an internet connection can participate in a fair, open financial system that empowers both lenders seeking returns and borrowers needing capital.

## Key Features

### 1. **Customizable Loan Agreements**
   - Borrowers and lenders can mutually agree on loan amount, interest rate, and duration
   - Interest rates specified in basis points for precise calculation
   - Flexible loan durations from days to months

### 2. **Automated Fund Management**
   - Smart contract holds and distributes funds automatically
   - Immediate fund transfer to borrower upon lender funding
   - Automatic repayment distribution to lender

### 3. **Transparent Loan Tracking**
   - All loan details publicly accessible on blockchain
   - Real-time loan status monitoring (pending, active, repaid, defaulted)
   - Complete transaction history preserved permanently

### 4. **Default Detection**
   - Built-in mechanism to identify overdue loans
   - Time-based automatic default checking
   - Clear loan status indicators

### 5. **Security & Trust**
   - Non-custodial design - contract doesn't hold funds longer than necessary
   - Role-based access control (only designated parties can interact)
   - Immutable terms once loan is created

## Future Scope

### Short-term Enhancements
1. **Collateralized Loans**: Add support for ERC-20 or NFT collateral to secure loans
2. **Partial Repayments**: Allow borrowers to make installment payments
3. **Credit Scoring**: Implement on-chain reputation system based on repayment history
4. **Loan Refinancing**: Enable renegotiation of terms for existing loans

### Medium-term Development
5. **Multi-Currency Support**: Accept various ERC-20 tokens as loan currency
6. **Insurance Pool**: Create a community insurance fund to protect lenders from defaults
7. **Automated Matching**: Implement algorithm to match borrowers with suitable lenders
8. **Grace Periods**: Add configurable grace periods before declaring defaults
9. **Early Repayment Discounts**: Incentivize early loan repayment with reduced interest

### Long-term Vision
10. **Cross-Chain Compatibility**: Enable lending across different blockchain networks
11. **DeFi Integration**: Connect with existing DeFi protocols for liquidity and yield optimization
12. **DAO Governance**: Transition to community governance for protocol parameters
13. **Oracle Integration**: Use price feeds for real-world asset-backed loans
14. **Legal Framework Integration**: Partner with legal entities for loan enforcement in traditional systems
15. **Mobile dApp**: Develop user-friendly mobile applications for easier access

---

## Technical Specifications

**Solidity Version**: ^0.8.0  
**License**: MIT  
**Network Compatibility**: Ethereum and EVM-compatible chains

## Core Functions

1. `createLoan()` - Borrower creates a loan proposal with agreed terms
2. `fundLoan()` - Lender funds the loan by sending ETH
3. `repayLoan()` - Borrower repays the loan with interest
4. `checkDefault()` - Check if a loan has defaulted
5. `getLoanDetails()` - Retrieve complete loan information

## Getting Started

### Prerequisites
- Node.js and npm installed
- Hardhat or Truffle development environment
- MetaMask or similar Web3 wallet
- Test ETH for deployment

### Installation
```bash
npm install
```

### Deployment
```bash
npx hardhat compile
npx hardhat run scripts/deploy.js --network <network-name>
```

## Security Considerations

- Always audit smart contracts before deploying to mainnet
- Test thoroughly on testnets (Sepolia, Goerli)
- Consider using OpenZeppelin contracts for enhanced security
- Implement rate limiting for production use

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is licensed under the MIT License.

---

**Disclaimer**: This smart contract is provided as-is for educational and development purposes. Always conduct thorough security audits before deploying to production or handling real funds.


Deployed Contract Address: 0x0722FbA2B2B9d4348F2754D7c0799186dB33ad6a
<img width="1362" height="722" alt="image" src="https://github.com/user-attachments/assets/4cd09e91-3fe3-45e8-af5d-a92830becfbd" />


