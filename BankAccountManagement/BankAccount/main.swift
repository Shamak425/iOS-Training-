import Foundation

import Foundation

// 4. Extension for currency formatting
extension Double {
    var currency: String {
        String(format: "₹%.2f", self)
    }
}


// 1. Custom banking errors
enum BankingError: Error {
    case accountNotFound
    case invalidAmount
    case insufficientBalance
    case accountAlreadyExists
    case sameAccountTransfer
    case minimumBalanceNotMaintained
}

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
        print("--------------------------------")
    }
    
    deinit {
        print("Account \(accountNumber) released from memory")
    }
}



// 5. Account manager
class AccountManager {
    private var accounts: [Int: BankAccount] = [:]
    
    func createAccount(name: String, accountNumber: Int,
                       initialDeposit: Double, accountType: AccountType) throws {
        guard accounts[accountNumber] == nil else {
            throw BankingError.accountAlreadyExists
        }
        guard initialDeposit >= 0 else {
            throw BankingError.invalidAmount
        }
        
        //CHECKING IF THE INITIAL DEPOSIT IS < 1000
        guard accountType != .SAVINGS || initialDeposit >= 1000 else{
            throw BankingError.minimumBalanceNotMaintained
        }
        
        let account = BankAccount(
            accountNumber: accountNumber,
            accountHolder: name,
            balance: initialDeposit,
            accountType: accountType
            
        )
        accounts[accountNumber] = account
        print("Account created successfully!")
    }
    
    func findAccount(_ accountNumber: Int) -> BankAccount? {
        accounts[accountNumber]
    }
    
    func depositMoney(accountNumber: Int, amount: Double) throws {
        guard let account = findAccount(accountNumber) else {
            throw BankingError.accountNotFound
        }
        try account.deposit(amount)
        print("Deposit successful! New balance: \(account.balance.currency)")
    }
    
    
    func withdrawMoney(accountNumber: Int, amount: Double) throws {
        guard let account = findAccount(accountNumber) else {
            throw BankingError.accountNotFound
        }
        try account.withdraw(amount)
        print("Withdrawal successful! Remaining balance: \(account.balance.currency)")
    }
    
    func transferMoney(from senderNumber: Int, to receiverNumber: Int,
                       amount: Double) throws {
        guard senderNumber != receiverNumber else {
            throw BankingError.sameAccountTransfer
        }
        guard let sender = findAccount(senderNumber),
              let receiver = findAccount(receiverNumber) else {
            throw BankingError.accountNotFound
        }
        guard amount > 0 else {
            throw BankingError.invalidAmount
        }
        guard sender.balance >= amount else {
            throw BankingError.insufficientBalance
        }
        
        // Validate before changing either account.
        try sender.withdraw(amount)
        try receiver.deposit(amount)
        print("Transfer successful!")
    }
    
    func displayAccount(_ accountNumber: Int) {
        guard let account = findAccount(accountNumber) else {
            print("Account not found!")
            return
        }
        
        account.displayDetails()
    }
    func displayAllAccounts() {
        guard !accounts.isEmpty else {
            print("No accounts available.")
            return
        }
        
        print("\nACCOUNT NUMBER     NAME     ACCOUNT TYPE      BALANCE       ")
        for account in accounts.values.sorted(by: {
            $0.accountNumber < $1.accountNumber
        }) {
            print("\(account.accountNumber) \(account.accountHolder)   \(account.accountType) \(account.balance.currency)")
        }
    }
}


// 6. Closure-based transaction wrapper
func performTransaction(
    operation: () throws -> Void,
    completion: (Bool) -> Void
) {
    do {
        try operation()
        completion(true)
    } catch {
        printError(error)
        completion(false)
    }
}

// 7. Convert errors into readable messages
func printError(_ error: Error) {
    switch error {
    case BankingError.accountNotFound:
        print("Error: Account not found!")
    case BankingError.invalidAmount:
        print("Error: Invalid amount!")
    case BankingError.insufficientBalance:
        print("Error: Insufficient balance!")
    case BankingError.accountAlreadyExists:
        print("Error: Account already exists!")
    case BankingError.sameAccountTransfer:
        print("Error: Cannot transfer to the same account!")
    case BankingError.minimumBalanceNotMaintained:
        print("Erroe: Savings account must maintain balance of ₹1000")
    default:
        print("Unexpected error!")
    }
}

// 8. Main menu
func main(){
    print("MAIN FUNCTION STARTED")
    let bank = AccountManager()
    var isRunning = true
    
    while isRunning {
        print("""
    
    ====================================
         BANK ACCOUNT MANAGEMENT
    ====================================
    1. Create Account
    2. View Account Details
    3. Deposit Money
    4. Withdraw Money
    5. Transfer Money
    6. Display All Accounts
    7. Exit
    Enter your choice:
    """)
        
        guard let choice = readLine(),
              let option = Int(choice) else {
            print("Invalid menu choice!")
            continue
        }
        
        switch option {
        case 1:
            print("Enter account holder name:")
            let name = readLine() ?? ""
            
            print("Enter account number:")
            guard let number = Int(readLine() ?? "") else {
                print("Invalid account number!")
                continue
            }
            
            print("Enter initial deposit:")
            guard let amount = Double(readLine() ?? "") else {
                print("Invalid amount!")
                continue
            }
            
            print("Enter account type (Savings / Current):")
            let typeInput = (readLine() ?? "").trimmingCharacters(in: .whitespacesAndNewlines).lowercased()

            guard let accountType = AccountType(rawValue: typeInput.uppercased()) else {
                print("Invalid account type!")
                continue
            }
            
            performTransaction(operation: {
                try bank.createAccount(name: name,
                                       accountNumber: number,
                                       initialDeposit: amount,
                                       accountType: accountType)
            }, completion: { success in
                if success { print("Welcome, \(name)!") }
            })
            
        case 2:
            print("Enter account number:")
            if let number = Int(readLine() ?? "") {
                bank.displayAccount(number)
            } else {
                print("Invalid account number!")
            }
            
        case 3:
            print("Enter account number:")
            guard let number = Int(readLine() ?? "") else {
                print("Invalid account number!")
                continue
            }
            print("Enter deposit amount:")
            guard let amount = Double(readLine() ?? "") else {
                print("Invalid amount!")
                continue
            }
            
            performTransaction(operation: {
                try bank.depositMoney(accountNumber: number, amount: amount)
            }, completion: { success in
                if success { print("Transaction completed.") }
            })
            
        case 4:
            print("Enter account number:")
            guard let number = Int(readLine() ?? "") else {
                print("Invalid account number!")
                continue
            }
            print("Enter withdrawal amount:")
            guard let amount = Double(readLine() ?? "") else {
                print("Invalid amount!")
                continue
            }
            
            performTransaction(operation: {
                try bank.withdrawMoney(accountNumber: number, amount: amount)
            }, completion: { success in
                if success { print("Transaction completed.") }
            })
        case 5:
            print("Enter sender account number:")
            guard let sender = Int(readLine() ?? "") else {
                print("Invalid account number!")
                continue
            }
            print("Enter receiver account number:")
            guard let receiver = Int(readLine() ?? "") else {
                print("Invalid account number!")
                continue
            }
            print("Enter transfer amount:")
            guard let amount = Double(readLine() ?? "") else {
                print("Invalid amount!")
                continue
            }
            
            performTransaction(operation: {
                try bank.transferMoney(from: sender, to: receiver, amount: amount)
            }, completion: { success in
                if success { print("Money transferred successfully!") }
            })
            
        case 6:
            bank.displayAllAccounts()
            
        case 7:
            isRunning = false
            print("Thank you for using our banking application!")
            
        default:
            print("Invalid choice!")
        }
    }
}


main()
