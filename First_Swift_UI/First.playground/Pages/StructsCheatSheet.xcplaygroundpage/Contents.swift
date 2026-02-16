//: [Previous](@previous)

import Foundation

print("====== SWIFT STRUCT CHEAT SHEET ======")


// MARK: - 1. Defining a Struct

struct User {
    let id: Int
    var name: String
}

let user1 = User(id: 1, name: "Vince")
print(user1)


// MARK: - 2. Stored Properties

struct Product {
    let id: Int
    var price: Double
    var inStock: Bool
}

var product = Product(id: 101, price: 9.99, inStock: true)
print(product)


// MARK: - 3. Mutating Properties

product.price = 12.99
product.inStock = false
print("Updated product:", product)


// MARK: - 4. Value Semantics (Copy on Write)

var originalUser = User(id: 2, name: "Anna")
var copiedUser = originalUser

copiedUser.name = "Anna Updated"

print("Original:", originalUser.name)
print("Copy:", copiedUser.name)
// originalUser is unchanged


// MARK: - 5. Custom Initializers

struct Car {
    let brand: String
    let year: Int

    init(brand: String) {
        self.brand = brand
        self.year = 2024
    }
}

let car = Car(brand: "Tesla")
print(car)


// MARK: - 6. Default Memberwise Initializer

struct Point {
    let x: Int
    let y: Int
}

let point = Point(x: 10, y: 20)
print(point)


// MARK: - 7. Computed Properties

struct Rectangle {
    let width: Double
    let height: Double

    var area: Double {
        width * height
    }
}

let rect = Rectangle(width: 5, height: 3)
print("Area:", rect.area)


// MARK: - 8. Methods in Structs

struct Counter {
    var value = 0

    mutating func increment() {
        value += 1
    }
}

var counter = Counter()
counter.increment()
counter.increment()
print("Counter value:", counter.value)


// MARK: - 9. Mutating Keyword (Required!)

struct BankAccount {
    var balance: Double

    mutating func deposit(_ amount: Double) {
        balance += amount
    }
}

var account = BankAccount(balance: 100)
account.deposit(50)
print("Balance:", account.balance)


// MARK: - 10. Static Properties & Methods

struct AppConfig {
    static let appName = "MyApp"
    static let version = "1.0"
}

print(AppConfig.appName, AppConfig.version)


// MARK: - 11. Struct with Optional Properties

struct Profile {
    let username: String
    var bio: String?
}

let profile = Profile(username: "vince", bio: nil)
print("Bio:", profile.bio ?? "No bio")


// MARK: - 12. Nested Structs

struct Order {
    struct Item {
        let name: String
        let price: Double
    }

    let items: [Item]
}

let order = Order(items: [
    .init(name: "Book", price: 10),
    .init(name: "Pen", price: 2)
])

print("Order items:", order.items)


// MARK: - 13. Structs Conforming to Protocols

struct Person: CustomStringConvertible {
    let name: String

    var description: String {
        "Person(name: \(name))"
    }
}

let person = Person(name: "Alex")
print(person)


// MARK: - 14. Equatable & Comparable

struct Score: Comparable {
    let value: Int

    static func < (lhs: Score, rhs: Score) -> Bool {
        lhs.value < rhs.value
    }
}

let scores = [Score(value: 80), Score(value: 95), Score(value: 70)]
print(scores.sorted())


// MARK: - 15. Structs in Collections

let users = [
    User(id: 1, name: "Vince"),
    User(id: 2, name: "Anna")
]

for user in users {
    print(user.name)
}


// MARK: - 16. Structs Are Immutable with let

let fixedUser = User(id: 3, name: "Fixed")
// fixedUser.name = "New Name" ❌ Compile error


// MARK: - 17. Structs vs Classes (Key Difference)

struct StructExample {
    var value: Int
}

class ClassExample {
    var value: Int
    init(value: Int) {
        self.value = value
    }
}

var structA = StructExample(value: 10)
var structB = structA
structB.value = 20

print("Struct A:", structA.value)
print("Struct B:", structB.value)

let classA = ClassExample(value: 10)
let classB = classA
classB.value = 20

print("Class A:", classA.value)
print("Class B:", classB.value)


// MARK: - 18. Struct with Private(set)

struct Game {
    private(set) var score = 0

    mutating func add(points: Int) {
        score += points
    }
}

var game = Game()
game.add(points: 10)
print("Game score:", game.score)


// MARK: - 19. Structs Are Sendable-Friendly

struct Settings {
    let theme: String
    let notificationsEnabled: Bool
}

let settings = Settings(theme: "dark", notificationsEnabled: true)
print(settings)


// MARK: - 20. Common Struct Mistake

struct Config {
    var url: String
}

let config = Config(url: "api.example.com")
// config.url = "new.api.com" ❌ let makes entire struct immutable


print("====== END OF STRUCT CHEAT SHEET ======")
