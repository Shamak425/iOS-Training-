import Foundation


func validate(_ name: String) -> Bool {
    guard !name.trimmingCharacters(in: .whitespaces).isEmpty else{
        return false
    }
    return true
}

