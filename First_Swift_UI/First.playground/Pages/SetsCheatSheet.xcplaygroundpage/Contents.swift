//: [Previous](@previous)

import Foundation

print("====== SWIFT SETS CHEAT SHEET ======")

// MARK: - 1. Defining a Set
var fruits: Set<String> = ["Apple", "Banana", "Orange"]
print(fruits)

// MARK: - 2. Creating an Empty Set
var emptySet = Set<String>()
print(emptySet)

// MARK: - 3. Adding Elements to a Set
fruits.insert("Grapes")
print(fruits)

// MARK: - 4. Removing Elements from a Set
fruits.remove("Banana")
print(fruits)

// MARK: - 5. Checking if a Set Contains an Element
let containsApple = fruits.contains("Apple")
print("Contains Apple:", containsApple)

// MARK: - 6. Set Union
let tropicalFruits: Set<String> = ["Mango", "Banana", "Papaya"]
let allFruits = fruits.union(tropicalFruits)
print("All Fruits:", allFruits)

// MARK: - 7. Set Intersection
let commonFruits = fruits.intersection(tropicalFruits)
print("Common Fruits:", commonFruits)

// MARK: - 8. Set Difference
let uniqueFruits = fruits.subtracting(tropicalFruits)
print("Unique Fruits:", uniqueFruits)

// MARK: - 9. Set Symmetric Difference
let symmetricDiff = fruits.symmetricDifference(tropicalFruits)
print("Symmetric Difference:", symmetricDiff)

// MARK: - 10. Checking if a Set is Subset of Another
let tropicalSubset = tropicalFruits.isSubset(of: allFruits)
print("Is tropical subset of allFruits:", tropicalSubset)

// MARK: - 11. Checking if a Set is Superset of Another
let isSuperset = allFruits.isSuperset(of: fruits)
print("Is allFruits superset of fruits:", isSuperset)

// MARK: - 12. Set is Disjoint
let disjointSets = fruits.isDisjoint(with: tropicalFruits)
print("Are fruits and tropicalFruits disjoint?", disjointSets)

// MARK: - 13. Set Count
let count = fruits.count
print("Number of fruits:", count)

// MARK: - 14. Iterating Through a Set
for fruit in fruits {
    print(fruit)
}

// MARK: - 15. Set with Different Data Types
let numbers: Set<Int> = [1, 2, 3, 4]
let letters: Set<Character> = ["A", "B", "C"]
print("Numbers:", numbers)
print("Letters:", letters)

// MARK: - 16. Sets Are Unordered
let shuffledSet = Set([1, 2, 3, 4, 5])
print("Shuffled set:", shuffledSet)

// MARK: - 17. Set and Optionals
var optionalSet: Set<String?> = ["Hello", nil, "World"]
print("Set with optional elements:", optionalSet)

// MARK: - 18. Set Operations on Large Sets
let largeSet1 = Set(1...1000)
let largeSet2 = Set(500...1500)
let largeIntersection = largeSet1.intersection(largeSet2)
print("Large set intersection count:", largeIntersection.count)

// MARK: - 19. Set Equality
let setA: Set<String> = ["Apple", "Banana"]
let setB: Set<String> = ["Banana", "Apple"]
let areSetsEqual = setA == setB
print("Are sets equal:", areSetsEqual)

// MARK: - 20. Set Performance Considerations
// Sets are optimized for fast lookups, adding, and removing elements (constant time O(1) on average).
let setPerformanceTest: Set = Set(1...10000)
print("Set performance test completed with set count:", setPerformanceTest.count)

print("====== END OF SETS CHEAT SHEET ======")
