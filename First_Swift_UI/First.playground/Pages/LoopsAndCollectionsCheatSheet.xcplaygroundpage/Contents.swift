//: [Previous](@previous)

import Foundation

print("====== SWIFT LOOPS IN COLLECTIONS CHEAT SHEET ======")


// MARK: - Sample Collections

let numbers = [1, 2, 3, 4, 5]
let names = ["Vince", "Anna", "John"]

let scores: [String: Int] = [
    "Math": 90,
    "Science": 85,
    "History": 88
]

let optionalNames: [String?] = ["Vince", nil, "Anna"]


// MARK: - 1. for-in Loop (Most Common)

for number in numbers {
    print("Number:", number)
}


// MARK: - 2. Loop with Index (Array)

for index in numbers.indices {
    print("Index:", index, "Value:", numbers[index])
}


// MARK: - 3. Enumerated (Index + Value)

for (index, value) in numbers.enumerated() {
    print("Index:", index, "Value:", value)
}


// MARK: - 4. Loop with where Condition

for number in numbers where number % 2 == 0 {
    print("Even number:", number)
}


// MARK: - 5. Loop Over Dictionary (Key, Value)

for (subject, score) in scores {
    print(subject, "=", score)
}


// MARK: - 6. Loop Over Keys or Values Only

for key in scores.keys {
    print("Key:", key)
}

for value in scores.values {
    print("Value:", value)
}


// MARK: - 7. forEach (Functional Style)

numbers.forEach { number in
    print("forEach number:", number)
}


// MARK: - 8. map (Transform Values)

let doubled = numbers.map { $0 * 2 }
print("Mapped:", doubled)


// MARK: - 9. compactMap (Remove nils)

let validNames = optionalNames.compactMap { $0 }
print("Compact mapped:", validNames)


// MARK: - 10. filter (Keep What Matches)

let highNumbers = numbers.filter { $0 > 3 }
print("Filtered:", highNumbers)


// MARK: - 11. reduce (Combine into One Value)

let sum = numbers.reduce(0) { result, number in
    result + number
}
print("Reduced sum:", sum)


// MARK: - 12. reduce (Shorthand)

let sumShort = numbers.reduce(0, +)
print("Reduced sum (short):", sumShort)


// MARK: - 13. Dictionary map / filter

let scoreDescriptions = scores.map { key, value in
    "\(key): \(value)"
}
print("Mapped dictionary:", scoreDescriptions)

let passedSubjects = scores.filter { $0.value >= 90 }
print("Filtered dictionary:", passedSubjects)


// MARK: - 14. Loop with break and continue

for number in numbers {
    if number == 3 {
        continue
    }
    if number == 5 {
        break
    }
    print("Loop control:", number)
}


// MARK: - 15. while Loop

var index = 0
while index < numbers.count {
    print("While loop:", numbers[index])
    index += 1
}


// MARK: - 16. repeat-while Loop

var counter = 0
repeat {
    print("Repeat while:", counter)
    counter += 1
} while counter < 3


// MARK: - 17. Nested Loops

for name in names {
    for number in numbers {
        print(name, number)
    }
}


// MARK: - 18. Looping Ranges

for i in 1...5 {
    print("Closed range:", i)
}

for i in 1..<5 {
    print("Half-open range:", i)
}


// MARK: - 19. Looping Strings (Characters)

let text = "Swift"

for char in text {
    print("Character:", char)
}


// MARK: - 20. Loop with guard

func printPositiveNumbers(_ numbers: [Int]) {
    for number in numbers {
        guard number > 0 else {
            print("Skipping non-positive:", number)
            continue
        }
        print("Positive:", number)
    }
}

printPositiveNumbers([3, -1, 4, 0, 2])


// MARK: - 21. Looping with zip

let letters = ["A", "B", "C"]
let values = [1, 2, 3]

for (letter, value) in zip(letters, values) {
    print(letter, value)
}


// MARK: - 22. Looping with stride

for i in stride(from: 0, to: 10, by: 2) {
    print("Stride:", i)
}


// MARK: - 23. Common Loop Mistake

// ❌ Modifying collection while looping
// for number in numbers {
//     numbers.append(6) // Crash / undefined behavior
// }


print("====== END OF LOOPS CHEAT SHEET ======")
