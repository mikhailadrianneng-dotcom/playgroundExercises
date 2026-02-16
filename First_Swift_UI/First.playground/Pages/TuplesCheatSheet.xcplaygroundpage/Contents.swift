//: [Previous](@previous)

import Foundation

print("====== SWIFT TUPLES CHEAT SHEET ======")


// MARK: - 1. Creating Tuples

let simpleTuple = (1, "Swift", true)
print(simpleTuple)

let namedTuple = (id: 1, name: "Vince", isActive: true)
print(namedTuple)


// MARK: - 2. Accessing Tuple Values

print(simpleTuple.0)      // 1
print(simpleTuple.1)      // "Swift"
print(simpleTuple.2)      // true

print(namedTuple.id)
print(namedTuple.name)
print(namedTuple.isActive)


// MARK: - 3. Destructuring Tuples

let (id, name, isActive) = namedTuple
print(id, name, isActive)


// MARK: - 4. Ignoring Values with _

let (_, onlyName, _) = namedTuple
print("Only name:", onlyName)


// MARK: - 5. Tuple as Function Return Type

func fetchUser() -> (id: Int, name: String) {
    return (1, "Vince")
}

let user = fetchUser()
print("User:", user.id, user.name)


// MARK: - 6. Tuple as Function Parameter

func printUser(_ user: (Int, String)) {
    print("User:", user.0, user.1)
}

printUser((2, "Anna"))


// MARK: - 7. Tuple Comparison (Same Types & Count)

let a = (1, 2)
let b = (1, 3)

print("Equal:", a == b)
print("Less than:", a < b)


// MARK: - 8. Tuples with Optionals

let response: (code: Int, message: String?) = (200, nil)
print("Message:", response.message ?? "No message")


// MARK: - 9. Tuples in Switch Statements

let httpStatus = (code: 404, message: "Not Found")

switch httpStatus {
case (200, _):
    print("Success")
case (400...499, _):
    print("Client Error")
case (500...599, _):
    print("Server Error")
default:
    print("Unknown status")
}


// MARK: - 10. Pattern Matching with Tuples

let point = (x: 0, y: 5)

switch point {
case (0, 0):
    print("At origin")
case (0, _):
    print("On Y-axis")
case (_, 0):
    print("On X-axis")
default:
    print("Somewhere else")
}


// MARK: - 11. Tuples with Guard Let

func process(_ input: (Int?, String?)) {
    guard let id = input.0,
          let name = input.1 else {
        print("Invalid input")
        return
    }
    print("Processed:", id, name)
}

process((1, "Swift"))
process((nil, "Swift"))


// MARK: - 12. Tuples in Loops

let users = [(1, "Vince"), (2, "Anna"), (3, "John")]

for (id, name) in users {
    print("ID:", id, "Name:", name)
}


// MARK: - 13. Nested Tuples

let nested = (user: (id: 1, name: "Vince"), isAdmin: true)
print(nested.user.name, nested.isAdmin)


// MARK: - 14. Typealias for Tuples

typealias UserInfo = (id: Int, name: String)

let info: UserInfo = (1, "Vince")
print(info.id, info.name)


// MARK: - 15. Tuples vs Structs (When to Use)

func loginResult(success: Bool) -> (Bool, String) {
    return success ? (true, "Welcome!") : (false, "Login failed")
}

let result = loginResult(success: true)
print(result.0, result.1)


// MARK: - 16. Common Tuple Mistake

let confusing = (1, 2, 3)
// confusing.3 ❌ Out of range

print("====== END OF TUPLES CHEAT SHEET ======")
