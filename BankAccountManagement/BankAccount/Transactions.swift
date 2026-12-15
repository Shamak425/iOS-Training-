import Foundation

struct Transaction: Identifiable{
    let id: UUID
    let type: TransactionType
    let amount: Double
    let date: Date
    
    init(id: UUID, type: TransactionType, amount: Double, date: Date) {
        self.id = id
        self.type = type
        self.amount = amount
        self.date = date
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
