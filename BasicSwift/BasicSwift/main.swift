////
////  main.swift
////  BasicSwift
////
////  Created by abdulraheemk on 14/12/26.
////
//
//import Foundation
//
//let numbers = [3,25,6,7]
////print(a.sorted(by: >))
//
//func closureByDesc (first: Int, second: Int) -> Bool{
//    return first > second
//}
//let sortedArray = numbers.sorted(by: closureByDesc(first:second:))
//print(sortedArray)
//
//let array = [4,-5,2,3,45]
//let sortedArray2 = array.sorted(by: { $0 > $1})
//print(sortedArray2)
//
//
//let multiplied = array.map({$0 * 2})
//print(multiplied)
//

//let multiply = {(a: Int,b: Int) -> Int in
//    return a*b
//}
//print(multiply(2, 3))




//struct Student{
//    var name: String
//    var marks: Int
//}
//
//let students=[Student(name: "Shama", marks: 20), Student(name: "Priya", marks: 30), Student(name: "Rita", marks: 40)]
//
//let sortedBasedOnMarks = students.sorted(by: {$0.marks < $1.marks})
//
//print(sortedBasedOnMarks)

//var symbol = "*"
//for i in 1...5 {
//    for j in 1...i{
//        print(symbol,terminator: " ")
//    }
//    print()
//}




//Arrrays
//var names: [String] = ["Amit","RAhul","Priyanka"]
//names.append("Ram")
//names.insert("Shama", at: 3)
//names[1]="Ram"
//print(names)
//
//
//for name in names {
//    print(name.count)
//}





//Set -> Unique values
//var numbers: Set<Int> = [1,4,5,6,7,4]
//numbers.insert(38)
//let result = numbers.remove(1) // return type of remove is optional
//print(result!)
//print(numbers)
//print(numbers.contains(5))




//Dictonary [key value pair]
//var students = ["rahul" : 34, "Priya": 45]
//print(students["rahul"]!)
//students["Ram"] = 56 //added a new property to the dictonary
//print(students)
//
//var student: [String : Int] = ["Shama":23,"Rahul":45,"Ram":67]
//print(student)
//student.removeValue(forKey: "Shama") //removed a value from dictonary
//print(student)
//print(student.keys)
//print(student.values)





//Example Problem - Task
//enum Subjects: String,CustomStringConvertible{
//    case java,swift,sql
//    
//    var description: String{
//        return rawValue
//    }
//}
//
//struct Student{
//    var name: String
//    var subjects: [Subjects:Int]
//}
//
//let student1 = Student(name: "Ram", subjects: [.java : 34, .swift:80, .sql:80])
//
//let student2 = Student(name: "Rahul", subjects: [.java : 35, .swift:50, .sql:40])
//
//print(student1)
//print(student2)
//
//func calculateMarks(student: Student) -> Int{
//    var totalMarks: Int = 0
//    for marks in student.subjects{
//        totalMarks += marks.value
//    }
//    return totalMarks
//}

//print(calculateMarks(student: student1))





//
//class Box: Equatable, Comparable{
//    var name: String
//    
//    init(_ name: String) {
//        self.name = name
//        print("in init")
//    }
//    
//    deinit{
//        print("Object is destroyed")
//    }
//    
//    static func == (lhs:Box, rhs:Box)-> Bool{
//            lhs.name == rhs.name
//        }
//    
//    static func < (lhs:Box, rhs:Box)-> Bool{
//        lhs.name < rhs.name
//    }
//
//}




//do{
//    let b1 = Box("box1")
//    let b2 = Box("box2")
//    
//    let boxes = [b1, b2]
//    let result = boxes.sorted()
//    print(result)
//
//}




//Inheritance
class Animal{
    func speak(){
        print(".....")
    }
}

class Dog: Animal{
    override func speak(){
        print("woof")
    }
}

let animal: Animal=Dog()
animal.speak()

