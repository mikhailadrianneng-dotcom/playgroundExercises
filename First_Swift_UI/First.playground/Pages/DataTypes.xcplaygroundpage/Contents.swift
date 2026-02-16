import UIKit
import Foundation
// 1. String
let name = "Vince"
print("Hello, I am \(name)")

// 2. Int
let age = 30
print("I am \(age) years old")

// 3. Double
let pi = 3.14159
print("Pi is approximately \(pi)")

// 4. Float
let temperature: Float = 72.5
print("The temperature is \(temperature)°F")

// 5. Bool
let isActive = true
if isActive {
    print("The system is active")
} else {
    print("The system is inactive")
}

// 6. Array
let fruits = ["Apple", "Banana", "Cherry"]
print(fruits[0])  // Apple

// 7. Dictionary
let person: [String : Any] = ["name": "Vince", "age": 30, "city": "New York"]
print(person["name"] ?? "Unknown")  // Vince

// 8. Set
let colors: Set = ["Red", "Blue", "Green"]
print(colors.contains("Blue"))  // true

// 9. Optional
var username: String? = "Vince"
print(username ?? "No username")  // Vince

username = nil
print(username ?? "No username")  // No username

// 10. Tuple
let personInfo = (name: "Vince", age: 30)
print("\(personInfo.name) is \(personInfo.age) years old")

// 11. Type Alias
typealias Meter = Double
let distance: Meter = 5.5
print("Distance: \(distance) meters")

// 12. Struct
struct Person {
    var name: String
    var age: Int
}

let vince = Person(name: "Vince", age: 30)
print("\(vince.name) is \(vince.age) years old")

// 13. Enum
enum Direction {
    case north, south, east, west
}

let currentDirection = Direction.north
switch currentDirection {
case .north:
    print("Heading North")
case .south:
    print("Heading South")
default:
    print("Unknown direction")
}

// 14. Any & AnyObject
let randomValue: Any = 42
print(randomValue)  // 42

let randomString: Any = "Hello"
print(randomString)  // "Hello"

// 15. Nil-Coalescing Operator (??)
let nameOptional: String? = nil
let greeting = "Hello, \(nameOptional ?? "Guest")!"
print(greeting)  // "Hello, Guest!"

// 16. Range
let numbers = 1...5
for number in numbers {
    print(number)  // 1, 2, 3, 4, 5
}

let isValid = (6...10).contains(8)
print(isValid)  // true

// 17. Closure
let greet = { (name: String) in
    print("Hello, \(name)!")
}

greet("Vince")  // "Hello, Vince!"

// 18. Date
let currentDate = Date()
print("Current Date: \(currentDate)")

// 19. Error Handling
enum CustomError: Error {
    case invalidAge
}

func checkAge(age: Int) throws {
    if age < 18 {
        throw CustomError.invalidAge
    } else {
        print("Age is valid")
    }
}

do {
    try checkAge(age: 15)
} catch CustomError.invalidAge {
    print("Age is too young!")
}

// 20. AnyHashable
let hashableValue: AnyHashable = "Hello"
print(hashableValue)  // "Hello"

// 21. Guard Statement
func checkIfAdult(age: Int) {
    guard age >= 18 else {
        print("Not an adult")
        return
    }
    print("You are an adult")
}

checkIfAdult(age: 16)  // "Not an adult"
checkIfAdult(age: 25)  // "You are an adult"

// 22. Type Safety
let integer: Int = 42
let double: Double = 3.14
let string: String = "Swift"

print("Integer: \(integer), Double: \(double), String: \(string)")

