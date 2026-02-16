//: [Previous](@previous)

import Foundation

print("====== SWIFT STRUCT vs CLASS CHEAT SHEET ======")


// MARK: - 1. Definition

struct MyStruct {
    var value: Int
}

class MyClass {
    var value: Int
    init(value: Int) {
        self.value = value
    }
}


// MARK: - 2. Value Type vs Reference Type

var structA = MyStruct(value: 10)
var structB = structA
structB.value = 20

print("Struct A:", structA.value) // 10
print("Struct B:", structB.value) // 20

let classA = MyClass(value: 10)
let classB = classA
classB.value = 20

print("Class A:", classA.value) // 20
print("Class B:", classB.value) // 20


// MARK: - 3. Memory Behavior

// Structs are copied when passed around
// Classes pass references (pointers) to the same instance


// MARK: - 4. Mutability

let immutableStruct = MyStruct(value: 5)
// immutableStruct.value = 10 ❌ Not allowed

let mutableClass = MyClass(value: 5)
mutableClass.value = 10 // ✅ Allowed
print("Mutable class value:", mutableClass.value)


// MARK: - 5. Mutating Methods

struct CounterStruct {
    var count = 0

    mutating func increment() {
        count += 1
    }
}

var counterStruct = CounterStruct()
counterStruct.increment()

class CounterClass {
    var count = 0

    func increment() {
        count += 1
    }
}


// MARK: - 6. Inheritance

// Structs ❌ cannot inherit
// class ChildStruct: MyStruct ❌

class ParentClass {
    func greet() {
        print("Hello from parent")
    }
}

class ChildClass: ParentClass {
    override func greet() {
        print("Hello from child")
    }
}

let child = ChildClass()
child.greet()


// MARK: - 7. Initializers

// Structs get a free memberwise initializer
let freeInitStruct = MyStruct(value: 99)

// Classes must define initializers
let manualInitClass = MyClass(value: 99)


// MARK: - 8. Deinitializers

// Structs ❌ no deinit

class Resource {
    deinit {
        print("Resource released")
    }
}

var resource: Resource? = Resource()
resource = nil


// MARK: - 9. Identity (===)

// Structs ❌ no identity check
// Classes ✅ reference identity

let classC = MyClass(value: 1)
let classD = classC

print("Same instance:", classC === classD)


// MARK: - 10. Thread Safety & Concurrency

// Structs are Sendable by default if properties are Sendable
struct SafeData {
    let value: Int
}

// Classes are NOT Sendable by default
final class UnsafeData {
    var value: Int = 0
}


// MARK: - 11. Performance (General Rule)

// Structs: faster, stack-friendly, no ARC overhead
// Classes: ARC cost, heap allocation


// MARK: - 12. ARC (Automatic Reference Counting)

// Structs ❌ no ARC
// Classes ✅ ARC manages memory


// MARK: - 13. Protocol Conformance

protocol Resettable {
    mutating func reset()
}

struct ResetStruct: Resettable {
    var value = 10
    mutating func reset() {
        value = 0
    }
}

class ResetClass: Resettable {
    var value = 10
    func reset() {
        value = 0
    }
}


// MARK: - 14. Use in SwiftUI

// Views are structs (value semantics = predictable UI)
struct MyView {
    let title: String
}


// MARK: - 15. Copying Behavior in Functions

func modifyStruct(_ s: MyStruct) -> MyStruct {
    var copy = s
    copy.value = 100
    return copy
}

func modifyClass(_ c: MyClass) {
    c.value = 100
}

var s = MyStruct(value: 1)
let modifiedStruct = modifyStruct(s)
print("Original struct:", s.value)
print("Modified struct:", modifiedStruct.value)

let c = MyClass(value: 1)
modifyClass(c)
print("Modified class:", c.value)


// MARK: - 16. When to Use Struct

// ✅ Data models
// ✅ Immutable data
// ✅ Thread-safe values
// ✅ SwiftUI views
// ✅ Performance-critical code


// MARK: - 17. When to Use Class

// ✅ Shared mutable state
// ✅ Identity matters
// ✅ Inheritance required
// ✅ Objective-C interoperability
// ✅ Lifecycle management (deinit)


// MARK: - 18. Common Interview Summary

print("""
Struct:
- Value type
- Copied on assignment
- No inheritance
- Thread-safe by default
- Preferred in Swift

Class:
- Reference type
- Shared mutable state
- Supports inheritance
- Uses ARC
- Needed for identity & lifecycle
""")


print("====== END OF STRUCT vs CLASS CHEAT SHEET ======")
