import Foundation

import Foundation


// 8. Main menu
func main(){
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
    6. Search By Name
    7. Display All Accounts
    8. Exit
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
            let name = (readLine() ?? "" )
            if !validate(name){
                print("Invalid name")
            }
            
            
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
            print("Enter a name to search:")
            let findName = (readLine() ?? "" )
            if !validate(findName){
                print("Invalid name")
            }
            
            performTransaction(operation: {
                let results = bank.searchAccountByName(findName)
                for account in results{
                    bank.displayAccount(account.accountNumber)
                }
            },completion: { success in
                if success { print("Name Found!")}})
            
        case 7:
            bank.displayAllAccounts()
            
        case 8:
            isRunning = false
            print("Thank you for using our banking application!")
            
        default:
            print("Invalid choice!")
        }
    }
}


main()
