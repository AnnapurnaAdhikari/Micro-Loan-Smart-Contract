// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title MicroLoan
 * @dev Smart contract for peer-to-peer micro-lending with agreed terms
 */
contract MicroLoan {
    
    struct Loan {
        address borrower;
        address lender;
        uint256 amount;
        uint256 interestRate; // Interest rate in basis points (e.g., 500 = 5%)
        uint256 dueDate;
        uint256 totalRepayment;
        bool isActive;
        bool isRepaid;
    }
    
    mapping(uint256 => Loan) public loans;
    uint256 public loanCounter;
    
    event LoanCreated(
        uint256 indexed loanId,
        address indexed borrower,
        address indexed lender,
        uint256 amount,
        uint256 interestRate,
        uint256 dueDate
    );
    
    event LoanFunded(uint256 indexed loanId, address indexed lender, uint256 amount);
    event LoanRepaid(uint256 indexed loanId, address indexed borrower, uint256 amount);
    event LoanDefaulted(uint256 indexed loanId, address indexed borrower);
    
    /**
     * @dev Create a new loan agreement
     * @param _lender Address of the lender
     * @param _amount Loan amount in wei
     * @param _interestRate Interest rate in basis points (e.g., 500 = 5%)
     * @param _durationInDays Loan duration in days
     */
    function createLoan(
        address _lender,
        uint256 _amount,
        uint256 _interestRate,
        uint256 _durationInDays
    ) external returns (uint256) {
        require(_lender != address(0), "Invalid lender address");
        require(_amount > 0, "Loan amount must be greater than 0");
        require(_interestRate > 0 && _interestRate <= 10000, "Invalid interest rate");
        require(_durationInDays > 0, "Duration must be greater than 0");
        
        uint256 loanId = loanCounter++;
        uint256 dueDate = block.timestamp + (_durationInDays * 1 days);
        uint256 totalRepayment = _amount + (_amount * _interestRate / 10000);
        
        loans[loanId] = Loan({
            borrower: msg.sender,
            lender: _lender,
            amount: _amount,
            interestRate: _interestRate,
            dueDate: dueDate,
            totalRepayment: totalRepayment,
            isActive: false,
            isRepaid: false
        });
        
        emit LoanCreated(loanId, msg.sender, _lender, _amount, _interestRate, dueDate);
        
        return loanId;
    }
    
    /**
     * @dev Lender funds the loan by sending ETH
     * @param _loanId ID of the loan to fund
     */
    function fundLoan(uint256 _loanId) external payable {
        Loan storage loan = loans[_loanId];
        
        require(msg.sender == loan.lender, "Only designated lender can fund");
        require(!loan.isActive, "Loan already funded");
        require(msg.value == loan.amount, "Must send exact loan amount");
        require(block.timestamp < loan.dueDate, "Loan has expired");
        
        loan.isActive = true;
        
        // Transfer funds to borrower
        payable(loan.borrower).transfer(loan.amount);
        
        emit LoanFunded(_loanId, msg.sender, loan.amount);
    }
    
    /**
     * @dev Borrower repays the loan with interest
     * @param _loanId ID of the loan to repay
     */
    function repayLoan(uint256 _loanId) external payable {
        Loan storage loan = loans[_loanId];
        
        require(msg.sender == loan.borrower, "Only borrower can repay");
        require(loan.isActive, "Loan is not active");
        require(!loan.isRepaid, "Loan already repaid");
        require(msg.value == loan.totalRepayment, "Must send exact repayment amount");
        
        loan.isRepaid = true;
        loan.isActive = false;
        
        // Transfer repayment to lender
        payable(loan.lender).transfer(loan.totalRepayment);
        
        emit LoanRepaid(_loanId, msg.sender, loan.totalRepayment);
    }
    
    /**
     * @dev Check if a loan is defaulted (past due date and not repaid)
     * @param _loanId ID of the loan to check
     */
    function checkDefault(uint256 _loanId) external view returns (bool) {
        Loan storage loan = loans[_loanId];
        return (loan.isActive && !loan.isRepaid && block.timestamp > loan.dueDate);
    }
    
    /**
     * @dev Get loan details
     * @param _loanId ID of the loan
     */
    function getLoanDetails(uint256 _loanId) external view returns (
        address borrower,
        address lender,
        uint256 amount,
        uint256 interestRate,
        uint256 dueDate,
        uint256 totalRepayment,
        bool isActive,
        bool isRepaid
    ) {
        Loan storage loan = loans[_loanId];
        return (
            loan.borrower,
            loan.lender,
            loan.amount,
            loan.interestRate,
            loan.dueDate,
            loan.totalRepayment,
            loan.isActive,
            loan.isRepaid
        );
    }
}
