import Foundation

////-----LAb1-----
//let reader="Mira"
////reader  "Vijay"
//
//var pagesRead=12
//pagesRead += 8
//let dailyGoal = 25
//let goalMet = pagesRead >= dailyGoal
//
//
//print("Reader: \(reader)")
//print("PAges today : \(pagesRead)")
//print("Goal met : \(goalMet)" )




////--------Lab 2:
//let rawRating :String? = "anything"
//if let text = rawRating, let rating = Int(text){
//    print("Rating: \(rating) stars")
//}else{
//    print("Rating is missing or invalid")
//}
//
//let fallback = rawRating ?? "No rating"
//print(fallback)




///------lab 3:
//struct Progress{
//    var pages = 0
//    var pagesRead = 20
//}
//var first = Progress()
//var second = first
//second.pages = 10
//print (first.pages, second.pages )
//
//second.pagesRead = 50
//print (first.pagesRead, second.pagesRead )
//
//class Session{ var pages = 0}
//let a = Session()
//let b=a
//b.pages = 10
//print(a.pages, b.pages)





//Example of Student using Struct
//struct Student{
//    var name: String
//    var marks: Int = 30
//
//    init(name: String) {
//        self.name = name
//    }
//
//    func results() -> String{
//        marks >= 40 ? "Pass" : "Fail"
//    }
//}
//
//var student1=Student(name:"Shama")
//print(student1.name,student1.marks)
//print(student1.results())
//
//var student2 = Student(name:"Teja")
//print(student2.name)







//Example of BankAccount using class
//class BankAccount{
//    let holder: String
//    var balance: Double
//
//    init(holder: String, balance: Double) {
//        self.holder = holder
//        self.balance = balance
//    }
//
////    func deposit(_ amount: Double){
////        guard amount > 0 else {return}
////        balance += amount
////    }
//    func deposit(_ amount: Double){
//        if (amount > 0){balance += amount }
//            else { return }
//    }
//
//}
//
//let ac1=BankAccount(holder: "Shama", balance: 200)
//ac1.deposit(300)
//print(ac1.holder ,ac1.balance)






//Protocol Example
//protocol Summarizable{
//    var summary: String { get}
//    var value: Int { get }
//}
//struct Book: Summarizable{
//    let title: String
//    var summary: String{"Book: \(title)"}
//    var value = 12
//}
//
//var book1=Book(title: "English")
//print(book1.title)



//Closure example
//let names = ["mina","kai","bo"]
//let sorted = names.sorted{left,right in
//          left.count < right.count
//}
//
//print(sorted)




//Error Handling with do,try,catch
//enum InputError: Error {case negative}
//func squareRootInput(_ value: Int) throws -> Int {
//    guard value >= 0 else { throw InputError.negative }
//    return value
//}
//do{
//    let result = try squareRootInput(-22)
//    print(result)
//}catch InputError.negative{
//    print("Enter zero or a positive number")
//}catch{
//    print("Unexpected error: \(error)")
//}
//
//let positive = try! squareRootInput(4)
//print(positive)





//Enum and Protocol Example
//protocol Summarizable{
//    var summary: String {get}
//}
//
//enum ReadingState{
//    case planned
//    case reading(page: Int)
//    case finished
//}
//
//struct Book: Summarizable{
//    let title: String
//    let state: ReadingState
//    var summary: String{"\(title): \(state)"}
//}
//
//let book=Book(title: "Dune", state: .reading(page: 42))
//print(book.summary)





//let bank1 = BankingApp()
//bank1.main()

//extension String{
//    var wordCount: Int{
//        split { $0.isWhitespace }.count
//    }
//}
//let note = "Swift reads clearly"
//print(note.wordCount)
//


//let numbers = [1, 2, 3, 4, 5]
//perfomOperations(arr: numbers)


//1.1 Variables and constants
/* var score = 85
score = 92
let studentName = "Maya"
let pi = 3.14159
print(studentName, score, pi) */




//4.3: Trailing and escaping closure
//
//func calculate(_ a: Int, _ b: Int,
//               using operation: (Int, Int)->Int) -> Int {
//    operation(a,b)
//}
//
//let product = calculate(6,7){$0 * $1}
//print(product)
//
//var savedCompletion: (() -> Void)?
// 
//func register(completion: @escaping () -> Void ) {
//    savedCompletion = completion
//}
//
//register {
//    print("this runs later")
//}
//savedCompletion?()




//4.4 Capturing self and avoiding cycles

//class ScreenController {
//    var onFinish: (() -> Void)?
//    
//    func configure(){
//        onFinish = { [weak self] in
//            self?.finish()
//        }
//    }
//    
//    func finish(){
//        print("Finished")
//    }
//}
//
//let screen1 = ScreenController()
//screen1.configure()





//5.1 Extensions

//extension String{
//    var trimmed: String{
//        trimmingCharacters(in: .whitespacesAndNewlines)
//    }
//    var isBlank: Bool{   //isBlank a method which returns boolean value 
//        trimmed.isEmpty
//    }
//}
//
//let message = " Swift is fun "
//print(message.trimmed)
//print(" ".isBlank)




//5.2 Extending Int and Array
/*extension Int{
    var isEven: Bool{self % 2 == 0}  //componded property
    
    func squared() -> Int {         //Instance
        self * self
    }
}
print(8.isEven) //true
print(5.squared()) //25

extension Array where Element == Int {  //element == int -> constrained extension, so that it accepts only int rather than string or other values
    
    var total: Int{
        reduce(0, +) //reduce-> method
    }
}

print([2,4,6].total) //12 */





//6. Error Handling: do,try and catch


//6.1 Define and throw a custom error

/*enum BankError: Error{              // Customized Error Example: BankError
    case invalidAmount
    case insufficientFunds
}

struct Wallet{
    var balance: Double
    
   mutating func withdraw(_ amount: Double) throws {
        guard amount > 0 else {
            throw BankError.invalidAmount
        }
        guard amount <= balance else {
            throw BankError.insufficientFunds
        }
        balance -= amount
    }
}

var wallet = Wallet(balance: 1000)

do{
    try wallet.withdraw(300)
    print("Remaining: \(wallet.balance)")
} catch BankError.invalidAmount {
    print("Enter an amount greater than zero")
}catch BankError.insufficientFunds {
    print("Not enough balance")
} catch {
    print("Unexpected error: \(error)")
} */






//6.2 try:used in do-catch, try?: converts sucess in to optional value or failure into nil
//and try!: force-tries

/*func parseAge(_ text: String) throws -> Int {
    guard let age = Int(text), age >= 0 else {
        throw NSError( domain: "Age", code: 1)
    }
    return age
}

let maybeAge = try? parseAge("90")
print(maybeAge)//when "twenty"-> nil "90"->Optional(90) */





//7.ARC and Memory MAnagement   -> ARC- Autonatic Reference Counting

//7.1 Strong references and deinit
/*class FileSession{
    let filename: String
    
    init(filename: String) {            //initialization
        self.filename = filename
        print("Opened \(filename)")
    }
    
    deinit{                             //deinitialization
        print("Closed \(filename)")
    }
}

var session: FileSession? = FileSession(filename: "notes.txt")
session = nil                           //when session or the variable stores nil then deinit will get excuted    */





//7.2 Strong reference cycle

/* class Person{
    var apartment: Apartment?
}

class Apartment{
    weak var tenant: Person?
}

var person: Person? = Person() // strong reference
var apartment: Apartment? = Apartment() // strong reference

person?.apartment = apartment // Person's apartment property hold strong refernce to Apartment count increases
apartment?.tenant = person // Apartment's tenant has a weak refence to the Person count does not increase

person = nil
apartment = nil */




//8. Value vs reference semantics

/* var first = ["Ava","Noah"]
var second = first

second.append("Mia")

print(first)
print(second) */


//8.1 A let class referce
class Profile {
    var city: String

    init(city: String) {
        self.city = city
    }
}

let profile = Profile(city: "Pune")
print(profile.city)
profile.city = "Bengaluru"  // allowed
print(profile.city)
//profile = Profile(city: "Delhi") //not allowed



