//: [Previous](@previous)

import Foundation

print("====== SWIFT OPTIONALS CHEAT SHEET ======")


// MARK: - 1. Declaring Optionals

var optionalName: String? = "Vince"
var emptyName: String? = nil

print(optionalName ?? "No name")
print(emptyName ?? "No name")


// MARK: - 2. Force Unwrapping (!) — USE CAREFULLY

if optionalName != nil {
    print(optionalName!) // Unsafe if nil
}


// MARK: - 3. Optional Binding (if let)

if let name = optionalName {
    print("Unwrapped with if let:", name)
} else {
    print("Name is nil")
}


// MARK: - 4. Optional Binding (guard let)

func greet(_ name: String?) {
    guard let name = name else {
        print("No name provided")
        return
    }
    print("Hello,", name)
}

greet(optionalName)
greet(nil)


// MARK: - 5. Nil-Coalescing Operator (??)

let displayName = optionalName ?? "Guest"
print("Display name:", displayName)


// MARK: - 6. Optional Chaining (?.)

struct Person {
    var address: Address?
}

struct Address {
    var city: String
}

let person = Person(address: Address(city: "New York"))
let city = person.address?.city ?? "Unknown"

print("City:", city)


// MARK: - 7. Optional Properties

struct User {
    var middleName: String?
}

let user = User(middleName: nil)
print("Middle name:", user.middleName ?? "None")


// MARK: - 8. Optional Return Values

func findUser(id: Int) -> String? {
    return id == 1 ? "Vince" : nil
}

let foundUser = findUser(id: 2)
print("Found user:", foundUser ?? "Not found")


// MARK: - 9. Optional Arrays & Dictionaries

let numbers: [Int]? = [1, 2, 3]
print("First number:", numbers?.first ?? -1)

let scores: [String: Int]? = ["Math": 90]
print("Math score:", scores?["Math"] ?? 0)


// MARK: - 10. Optional Try (try?, try!)

enum NetworkError: Error {
    case failed
}

func fetchData(success: Bool) throws -> String {
    if success {
        return "Data loaded"
    } else {
        throw NetworkError.failed
    }
}

let result1 = try? fetchData(success: true)
print("try?:", result1 ?? "No data")

let result2 = try? fetchData(success: false)
print("try?:", result2 ?? "No data")


// MARK: - 11. Implicitly Unwrapped Optionals (!)

var apiToken: String!
apiToken = "abc123"

print("Implicit optional:", apiToken)


// MARK: - 12. Optional Pattern Matching

let value: Int? = 10

switch value {
case .some(let number):
    print("Has value:", number)
case .none:
    print("No value")
}


// MARK: - 13. Optional Map

let optionalAge: Int? = 21

let doubledAge = optionalAge.map { $0 * 2 }
print("Mapped optional:", doubledAge ?? 0)


// MARK: - 14. Optional FlatMap

let stringNumber: String? = "42"

let intNumber = stringNumber.flatMap { Int($0) }
print("FlatMapped:", intNumber ?? 0)


// MARK: - 15. Chaining Multiple Optionals

struct Company {
    var ceo: CEO?
}

struct CEO {
    var name: String?
}

let company = Company(ceo: CEO(name: "Vince"))
let ceoName = company.ceo?.name ?? "Unknown"

print("CEO:", ceoName)


// MARK: - 16. Optional Comparison

let x: Int? = 5
let y: Int? = nil

print("Compare optional to value:", x == 5)
print("Compare two optionals:", x == y)


// MARK: - 17. Optional as Function Parameter

func printLength(of text: String?) {
    print("Length:", text?.count ?? 0)
}

printLength(of: "Swift")
printLength(of: nil)


// MARK: - 18. Optional Tuple

let response: (code: Int, message: String)?
    = (200, "OK")

print("Response:", response?.message ?? "No response")


// MARK: - 19. Optional in Closures

let names: [String?] = ["Vince", nil, "Anna"]

let validNames = names.compactMap { $0 }
print("Non-nil names:", validNames)


// MARK: - 20. Common Optional Mistake (Example)

let forced: String? = nil
// print(forced!) // ❌ Crash — uncomment to see why

print("====== END OF OPTIONALS CHEAT SHEET ======")
