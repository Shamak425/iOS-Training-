import Foundation

// 2. Protocol describing account behavior
protocol AccountOperations {
    func deposit(_ amount: Double) throws
    func withdraw(_ amount: Double) throws
    func displayDetails()
}

// 3. Account class
class BankAccount: AccountOperations {
    let accountNumber: Int
    let accountHolder: String
    //Adding accountType
    let accountType: AccountType
    //adding [Transaction] to each account
    private(set) var transactions: [Transaction] = []
    
    private(set) var balance: Double
    
    init(accountNumber: Int, accountHolder: String, balance: Double,accountType: AccountType) {
        self.accountNumber = accountNumber
        self.accountHolder = accountHolder
        self.balance = balance
        self.accountType = accountType
    }
    
    func deposit(_ amount: Double) throws {
        guard amount > 0 else {
            throw BankingError.invalidAmount
        }
        balance += amount
    }
    
    func withdraw(_ amount: Double) throws {
        guard amount > 0 else {
            throw BankingError.invalidAmount
        }
        guard amount <= balance else {
            throw BankingError.insufficientBalance
        }
        guard accountType != .SAVINGS || balance - amount >= 1000 else {
            throw BankingError.minimumBalanceNotMaintained
        }
        balance -= amount
    }
    
    func displayDetails() {
        print("--------------------------------")
        print("Account Number : \(accountNumber)")
        print("Account Holder : \(accountHolder)")
        print("Balance        : \(balance.currency)")
        
        switch accountType{
        case .SAVINGS:
            print("Account Type   : Saving Account ")
        case .CURRENT:
            print("Account Type   : Saving Account ")
        }
        if !transactions.isEmpty {
            displayTransactionHistory()
        }
        print("--------------------------------")
    }
    
    deinit {
        print("Account \(accountNumber) released from memory")
    }
    
    //addTransaction method which created a traction for each account when called
    func addTransaction(type: TransactionType, amount: Double) {
        
        let transaction = Transaction(
            id: UUID(),
            type: type,
            amount: amount,
            date: Date()
        )
        
        transactions.append(transaction)
    }
    
    //to display all the transaction of a account
    func displayTransactionHistory(){
        print("\n========== TRANSACTION HISTORY ==========")
        
        for transaction in transactions {
            
            print("Transaction ID : \(transaction.id)")
            print("Type           : \(transaction.type.rawValue)")
            print("Amount         : \(transaction.amount.currency)")
            print("Date           : \(transaction.date)")
            
            print("--------------------------------")
        }
    }
}
