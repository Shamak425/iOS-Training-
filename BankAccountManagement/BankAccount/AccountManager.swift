
// 5. Account manager
class AccountManager{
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
        //added transaction while deposit
        account.addTransaction(type: .DEPOSIT, amount: amount)
        
        print("Deposit successful! New balance: \(account.balance.currency)")
    }
    
    
    func withdrawMoney(accountNumber: Int, amount: Double) throws {
        guard let account = findAccount(accountNumber) else {
            throw BankingError.accountNotFound
        }
        try account.withdraw(amount)
        //added transaction while withdraw
        account.addTransaction(type: .WITHDRAW, amount: amount)
        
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
        
        sender.addTransaction(type: .transferSent, amount: amount)
        receiver.addTransaction(type: .transferReceived, amount: amount)
        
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
    
    func searchAccountByName(_ findName: String) -> [BankAccount]{
        let searchResults = accounts.filter { account in
            account.value.accountHolder.lowercased().contains(findName.lowercased())
        }
        
        return Array(searchResults.values)
    }
}


