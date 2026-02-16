//: [Previous](@previous)

import Foundation

print("====== SWIFT FUNCTIONS CHEAT SHEET ======")


// MARK: - 1. Basic Function

func greet() {
    print("Hello, Swift!")
}

greet()


// MARK: - 2. Function with Parameters

func greet(name: String) {
    print("Hello, \(name)!")
}

greet(name: "Vince")


// MARK: - 3. Function with Return Value

func add(a: Int, b: Int) -> Int {
    return a + b
}

let sum = add(a: 3, b: 5)
print("Sum:", sum)


// MARK: - 4. External vs Internal Parameter Names

func multiply(_ a: Int, by b: Int) -> Int {
    a * b
}

print("Multiply:", multiply(3, by: 4))


// MARK: - 5. Default Parameter Values

func greetUser(name: String = "Guest") {
    print("Hello, \(name)")
}

greetUser()
greetUser(name: "Anna")


// MARK: - 6. Variadic Parameters

func average(_ numbers: Double...) -> Double {
    let total = numbers.reduce(0, +)
    return total / Double(numbers.count)
}

print("Average:", average(1, 2, 3, 4, 5))


// MARK: - 7. Optional Parameters

func printNickname(_ nickname: String?) {
    print("Nickname:", nickname ?? "None")
}

printNickname(nil)
printNickname("V")


// MARK: - 8. Returning Optionals

func findUser(id: Int) -> String? {
    id == 1 ? "Vince" : nil
}

print("User:", findUser(id: 2) ?? "Not found")


// MARK: - 9. Multiple Return Values (Tuples)

func fetchStatus() -> (code: Int, message: String) {
    (200, "OK")
}

let status = fetchStatus()
print(status.code, status.message)


// MARK: - 10. Inout Parameters

func increment(_ value: inout Int) {
    value += 1
}

var counter = 0
increment(&counter)
print("Counter:", counter)


// MARK: - 11. Throwing Functions

enum LoginError: Error {
    case invalidCredentials
}

func login(username: String, password: String) throws {
    guard username == "admin" && password == "1234" else {
        throw LoginError.invalidCredentials
    }
    print("Login successful")
}

do {
    try login(username: "admin", password: "1234")
} catch {
    print("Login failed")
}


// MARK: - 12. Rethrows

func execute(_ action: () throws -> Void) rethrows {
    try action()
}

try? execute {
    print("Executing safely")
}


// MARK: - 13. Functions as Variables (Closures)

let sayHello: (String) -> Void = { name in
    print("Hello,", name)
}

sayHello("Swift")


// MARK: - 14. Functions as Parameters

func perform(action: () -> Void) {
    action()
}

perform {
    print("Action performed")
}


// MARK: - 15. Functions Returning Functions

func makeMultiplier(_ factor: Int) -> (Int) -> Int {
    { value in value * factor }
}

let triple = makeMultiplier(3)
print("Triple:", triple(4))


// MARK: - 16. Trailing Closures

func download(completion: () -> Void) {
    completion()
}

download {
    print("Download complete")
}


// MARK: - 17. Autoclosures

func logIfTrue(_ condition: @autoclosure () -> Bool) {
    if condition() {
        print("Condition was true")
    }
}

logIfTrue(5 > 3)


// MARK: - 18. Generic Functions

func swapValues<T>(_ a: inout T, _ b: inout T) {
    let temp = a
    a = b
    b = temp
}

var x = 1
var y = 2
swapValues(&x, &y)
print("Swapped:", x, y)


// MARK: - 19. Nested Functions

func outerFunction() {
    func innerFunction() {
        print("Inner function")
    }
    innerFunction()
}

outerFunction()


// MARK: - 20. Recursion

func factorial(_ n: Int) -> Int {
    if n <= 1 { return 1 }
    return n * factorial(n - 1)
}

print("Factorial:", factorial(5))


// MARK: - 21. Function Overloading

func printValue(_ value: Int) {
    print("Int:", value)
}

func printValue(_ value: String) {
    print("String:", value)
}

printValue(10)
printValue("Swift")


// MARK: - 22. @discardableResult

@discardableResult
func log(_ message: String) -> Bool {
    print(message)
    return true
}

log("Logging without warning")


print("====== END OF FUNCTIONS CHEAT SHEET ======")
