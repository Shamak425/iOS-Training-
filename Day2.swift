
//value semantics
//struct Counter { var value = 0}
//var first = Counter()
//var second = first
//second.value = 7
//print(first = second)


//Closure syntax
//let add: (Int, Int) -> Int = { a,b in
//    return a + b
//}
//print(add(10,20))


//Add the elements in an array
//let numbers = [1,2,3,4,5]
//let add2 : ([Int]) -> Int = { arr in
//    var sum = 0
//    for num in arr{
//        sum += num
//    }
//    return sum
//}
//print(add2(numbers))


//Closure with collections

//func perfomOperations(arr : [Int]){
//    
//    let doubled = numbers.map { number in number * 2}
//    let evens = numbers.filter {$0.isMultiple(of: 2)}
//    let total = numbers.reduce(0) { partial, value in partial + value}
//    print("Doubled values \(doubled) ")
//    print("Even values:  \(evens) ")
//    print("Total sum:  \(total) ")
//    
//}




