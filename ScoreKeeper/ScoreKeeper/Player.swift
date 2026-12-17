import Foundation

//creating our owm model to store the data
struct Player: Identifiable{
    let id = UUID()
    
    var name: String
    var score: Int
}
