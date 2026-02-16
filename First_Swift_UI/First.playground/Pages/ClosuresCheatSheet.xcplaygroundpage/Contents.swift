//: [Previous](@previous)

import Foundation

print("====== SWIFT CLOSURES CHEAT SHEET ======")


// MARK: - 1. Basic Closure

let greet = {
    print("Hello, Swift!")
}

greet()

let letters = ["H" , "E" , "X" , "A"]

// long version
//let myCollection = letters.sorted(by: { (string1: String, string2: String) -> Bool in return string1 < string2 } )

// shorthand version
let myCollection = letters.sorted(by: { $0 < $1 } )

print(myCollection)
// returns ["A" , "E" , "H" , "X"]


// MARK: - 2. Closure with Parameters

let greetUser = { (name: String) in
    print("Hello, \(name)!")
}

greetUser("Vince")


// MARK: - 3. Closure with Return Value

let add: (Int, Int) -> Int = { a, b in
    return a + b
}

print("Add:", add(3, 5))


// MARK: - 4. Closure Type Inference

let multiply: (Int, Int) -> Int = { $0 * $1 }
print("Multiply:", multiply(4, 5))


// MARK: - 5. Trailing Closure Syntax

func perform(action: () -> Void) {
    action()
}

perform {
    print("Trailing closure executed")
}


// MARK: - 6. Closures as Function Parameters

func repeatAction(times: Int, action: () -> Void) {
    for _ in 0..<times {
        action()
    }
}

repeatAction(times: 3) {
    print("Repeated action")
}


// MARK: - 7. Capturing Values

var counter = 0

let increment = {
    counter += 1
    print("Counter:", counter)
}

increment()
increment()


// MARK: - 8. Closures Capture by Reference

var value = 10

let printValue = {
    print("Captured value:", value)
}

value = 20
printValue()  // Prints 20


// MARK: - 9. Escaping Closures

var completionHandlers: [() -> Void] = []

@MainActor
func addCompletion(_ handler: @escaping () -> Void) {
    completionHandlers.append(handler)
}

addCompletion {
    print("Escaping closure executed later")
}

completionHandlers.first?()


// MARK: - 10. Non-Escaping Closures (Default)

func executeNow(_ action: () -> Void) {
    action()
}

executeNow {
    print("Non-escaping closure")
}


// MARK: - 11. Autoclosures

func logIfTrue(_ condition: @autoclosure () -> Bool) {
    if condition() {
        print("Condition is true")
    }
}

logIfTrue(5 > 3)


// MARK: - 12. Closures with map

let numbers = [1, 2, 3, 4]

let squared = numbers.map { $0 * $0 }
print("Squared:", squared)


// MARK: - 13. Closures with filter

let evenNumbers = numbers.filter { $0 % 2 == 0 }
print("Even:", evenNumbers)


// MARK: - 14. Closures with reduce

let sum = numbers.reduce(0) { $0 + $1 }
print("Sum:", sum)


// MARK: - 15. Shorthand Argument Names

let doubled = numbers.map { $0 * 2 }
print("Doubled:", doubled)


// MARK: - 16. Sorting with Closures

let names = ["Vince", "Anna", "John"]

let sortedNames = names.sorted { $0 < $1 }
print("Sorted:", sortedNames)


// MARK: - 17. Closures with Multiple Parameters

let compare: (Int, Int) -> Bool = { a, b in
    a > b
}

print("Compare:", compare(5, 3))


// MARK: - 18. Closure as Return Value

func makeLogger(prefix: String) -> (String) -> Void {
    return { message in
        print("\(prefix): \(message)")
    }
}

let debugLog = makeLogger(prefix: "DEBUG")
debugLog("Something happened")


// MARK: - 19. Weak Self (Avoid Retain Cycles)
@MainActor
class Printer {
    var message = "Hello"

    func printLater() {
        DispatchQueue.main.async { [weak self] in
            guard let self else { return }
            print(self.message)
        }
    }
}

let printer = Printer()
printer.printLater()


// MARK: - 20. Common Closure Mistake

// ❌ Retain cycle example (DON'T DO THIS)
/*
class BadExample {
    var closure: (() -> Void)?

    func setup() {
        closure = {
            print(self) // strong capture
        }
    }
}
*/


print("====== END OF CLOSURES CHEAT SHEET ======")
