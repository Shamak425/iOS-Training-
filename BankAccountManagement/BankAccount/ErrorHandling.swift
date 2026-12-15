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

