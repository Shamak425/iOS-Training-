import Foundation
import SwiftData

@Model
final class Item{
    var timestamp: Date
    var name: String
    var dob: Date
    
    init(timestamp: Date, name: String, dob: Date) {
        self.timestamp = timestamp
        self.name = name
        self.dob = dob
    }
}
