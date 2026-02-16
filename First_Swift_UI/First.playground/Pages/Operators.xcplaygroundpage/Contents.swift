//: [Previous](@previous)

import Foundation

print("====== SWIFT OPERATORS SUMMARY ======")

// MARK: - 1. Arithmetic Operators

let a = 10
let b = 3

print("Addition:", a + b)        // 13
print("Subtraction:", a - b)     // 7
print("Multiplication:", a * b)  // 30
print("Division:", a / b)        // 3
print("Remainder:", a % b)       // 1


// MARK: - 2. Assignment Operators

var number = 5
number += 3   // number = number + 3
number -= 1
number *= 2
number /= 2

print("Assignment result:", number)


// MARK: - 3. Comparison Operators

print("Equal:", a == b)          // false
print("Not Equal:", a != b)      // true
print("Greater:", a > b)         // true
print("Less:", a < b)            // false
print("Greater or Equal:", a >= b)
print("Less or Equal:", a <= b)


// MARK: - 4. Logical Operators

let isLoggedIn = true
let isAdmin = false

print("AND:", isLoggedIn && isAdmin)
print("OR:", isLoggedIn || isAdmin)
print("NOT:", !isLoggedIn)


// MARK: - 5. Range Operators

let closedRange = 1...5
let halfOpenRange = 1..<5

print("Closed range:", closedRange.contains(5))     // true
print("Half-open range:", halfOpenRange.contains(5))// false


// MARK: - 6. Ternary Conditional Operator

let age = 20
let canVote = age >= 18 ? "Yes" : "No"
print("Can vote?", canVote)


// MARK: - 7. Nil-Coalescing Operator (??)

let username: String? = nil
let displayName = username ?? "Guest"
print("Display name:", displayName)


// MARK: - 8. Optional Chaining (?.)

struct User {
    var address: Address?
}

struct Address {
    var city: String
}

let user = User(address: Address(city: "New York"))
print("City:", user.address?.city ?? "Unknown")


// MARK: - 9. Type Casting Operators (is, as, as?, as!)

let value: Any = "Swift"

print("Is String:", value is String)

if let stringValue = value as? String {
    print("Casted value:", stringValue)
}


// MARK: - 10. Identity Operators (===, !==)

class Animal {}
let dog1 = Animal()
let dog2 = Animal()
let dog3 = dog1

print("Same instance:", dog1 === dog3) // true
print("Different instance:", dog1 !== dog2) // true


// MARK: - 11. Bitwise Operators

let x: UInt8 = 0b0011
let y: UInt8 = 0b0101

print("AND:", x & y)
print("OR:", x | y)
print("XOR:", x ^ y)
print("NOT:", ~x)
print("Left Shift:", x << 1)
print("Right Shift:", x >> 1)


// MARK: - 12. Overflow Operators (&+, &-, &*)

let max = UInt8.max
print("Overflow add:", max &+ 1) // wraps around to 0


// MARK: - 13. Compound Comparison Operators

let score = 85
print("Passed:", score >= 60 && score <= 100)


// MARK: - 14. Pattern Matching Operator (~=)

let range = 1...10
print("Pattern match:", range ~= 7)


// MARK: - 15. Assignment with Tuple

let (x1, x2) = (5, 10)
print("Tuple assignment:", x1, x2)


// MARK: - 16. Custom Operator (Advanced)

infix operator **

func ** (lhs: Int, rhs: Int) -> Int {
    return Int(pow(Double(lhs), Double(rhs)))
}

print("Custom operator:", 2 ** 3) // 8


print("====== END OF OPERATORS SUMMARY ======")
