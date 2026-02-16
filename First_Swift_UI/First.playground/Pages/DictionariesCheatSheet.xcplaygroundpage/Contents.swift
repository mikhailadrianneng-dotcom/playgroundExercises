//: [Previous](@previous)

import Foundation

print("====== SWIFT DICTIONARY CHEAT SHEET ======")

// MARK: - 1. Creating Dictionaries

let emptyDict: [String: Int] = [:]

var scores: [String: Int] = [
    "Math": 90,
    "Science": 85,
    "History": 88
]

print(scores)


// MARK: - 2. Accessing Values (Optional!)

print("Math score:", scores["Math"] ?? 0)
print("English score:", scores["English"] ?? -1)


// MARK: - 3. Adding & Updating Values

scores["English"] = 92
scores["Math"] = 95

print("Updated scores:", scores)


// MARK: - 4. Removing Values

scores["History"] = nil
scores.removeValue(forKey: "Science")

print("After removal:", scores)


// MARK: - 5. Checking Keys & Values

print("Has Math:", scores.keys.contains("Math"))
print("Has value 95:", scores.values.contains(95))


// MARK: - 6. Dictionary Count & IsEmpty

print("Count:", scores.count)
print("Is empty:", scores.isEmpty)


// MARK: - 7. Iterating Over Dictionary

for (subject, score) in scores {
    print(subject, ":", score)
}


// MARK: - 8. Iterating Keys & Values Separately

for key in scores.keys {
    print("Key:", key)
}

for value in scores.values {
    print("Value:", value)
}


// MARK: - 9. Updating with updateValue(_:forKey:)

let oldValue = scores.updateValue(100, forKey: "Math")
print("Old Math score:", oldValue ?? 0)


// MARK: - 10. Dictionary with Custom Types

struct User {
    let id: Int
    let name: String
}

let users: [Int: User] = [
    1: User(id: 1, name: "Vince"),
    2: User(id: 2, name: "Anna")
]

print(users[1]?.name ?? "Unknown")


// MARK: - 11. Dictionary with Optional Values

let settings: [String: String?] = [
    "theme": "dark",
    "token": nil
]

print(settings["theme"] ?? "none")
print(settings["token"] ?? "no token")


// MARK: - 12. Merging Dictionaries

let defaults = ["volume": 50, "brightness": 70]
let overrides = ["volume": 80]

let merged = defaults.merging(overrides) { _, new in new }
print("Merged:", merged)


// MARK: - 13. Dictionary Mapping

let doubledScores = scores.mapValues { $0 * 2 }
print("Doubled scores:", doubledScores)


// MARK: - 14. Filtering Dictionary

let highScores = scores.filter { $0.value >= 95 }
print("High scores:", highScores)


// MARK: - 15. CompactMap on Dictionary

let rawData: [String: String] = [
    "one": "1",
    "two": "two",
    "three": "3"
]

let numbers = rawData.compactMapValues { Int($0) }
print("Converted numbers:", numbers)


// MARK: - 16. Sorting Dictionaries

let sortedByValue = scores.sorted { $0.value > $1.value }
print("Sorted by score:", sortedByValue)


// MARK: - 17. Dictionary from Arrays (zip)

let keys = ["a", "b", "c"]
let values = [1, 2, 3]

let zippedDict = Dictionary(uniqueKeysWithValues: zip(keys, values))
print("Zipped dictionary:", zippedDict)


// MARK: - 18. Nested Dictionaries

let apiResponse: [String: Any] = [
    "user": [
        "id": 1,
        "name": "Vince"
    ],
    "success": true
]

if let user = apiResponse["user"] as? [String: Any],
   let name = user["name"] as? String {
    print("User name:", name)
}


// MARK: - 19. Dictionary Keys Must Be Hashable

enum Status: String {
    case active, inactive
}

let statusCounts: [Status: Int] = [
    .active: 10,
    .inactive: 3
]

print("Active users:", statusCounts[.active] ?? 0)


// MARK: - 20. Common Dictionary Mistake

let value = scores["Physics"]
// value is Int? — always optional!
print("Physics score:", value ?? -1)


print("====== END OF DICTIONARY CHEAT SHEET ======")
