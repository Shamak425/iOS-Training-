import Foundation

// 4. Extension for currency formatting
extension Double {
    var currency: String {
        String(format: "₹%.2f", self)
    }
}
