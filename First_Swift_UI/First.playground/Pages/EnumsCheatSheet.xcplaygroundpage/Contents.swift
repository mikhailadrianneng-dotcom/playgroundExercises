//: [Previous](@previous)

import Foundation

print("====== SWIFT ENUMS CHEAT SHEET ======")


// MARK: - 1. Basic Enum Declaration

enum Direction {
    case north
    case south
    case east
    case west
}

let move = Direction.north
print("Direction:", move)


// MARK: - 2. Multiple Cases on One Line

enum Planet {
    case mercury, venus, earth, mars
}

let home = Planet.earth
print("Planet:", home)


// MARK: - 3. Switch with Enum (Exhaustive)

switch move {
case .north:
    print("Going up")
case .south:
    print("Going down")
case .east:
    print("Going right")
case .west:
    print("Going left")
}


// MARK: - 4. Associated Values

enum Result {
    case success(data: String)
    case failure(error: String)
}

let response = Result.success(data: "Loaded")

switch response {
case .success(let data):
    print("Success:", data)
case .failure(let error):
    print("Failure:", error)
}


// MARK: - 5. Multiple Associated Values

enum LoginState {
    case loggedIn(username: String, token: String)
    case loggedOut
}

let state = LoginState.loggedIn(username: "Vince", token: "abc123")

switch state {
case .loggedIn(let username, let token):
    print("User:", username, "Token:", token)
case .loggedOut:
    print("No user")
}


// MARK: - 6. Named Associated Values

enum Payment {
    case creditCard(number: String, cvv: Int)
}

let payment = Payment.creditCard(number: "1234", cvv: 999)

switch payment {
case .creditCard(let number, let cvv):
    print("Card:", number, "CVV:", cvv)
}


// MARK: - 7. Raw Values (String)

enum APIEndpoint: String {
    case users = "/users"
    case posts = "/posts"
}

print("Raw value:", APIEndpoint.users.rawValue)


// MARK: - 8. Raw Values (Int + Auto Increment)

enum StatusCode: Int {
    case success = 200
    case notFound = 404
    case serverError = 500
}

print("Status:", StatusCode.success.rawValue)


// MARK: - 9. Initializing from Raw Value

let status = StatusCode(rawValue: 404)

switch status {
case .some(.notFound):
    print("Page not found")
default:
    print("Other status")
}


// MARK: - 10. Enum with Methods

enum Temperature {
    case celsius(Double)
    case fahrenheit(Double)

    func toCelsius() -> Double {
        switch self {
        case .celsius(let value):
            return value
        case .fahrenheit(let value):
            return (value - 32) * 5 / 9
        }
    }
}

let temp = Temperature.fahrenheit(86)
print("Converted:", temp.toCelsius())


// MARK: - 11. Enum with Computed Property

enum Device {
    case iPhone
    case iPad

    var description: String {
        switch self {
        case .iPhone:
            return "This is an iPhone"
        case .iPad:
            return "This is an iPad"
        }
    }
}

print(Device.iPhone.description)


// MARK: - 12. Enum with Mutating Method

enum LightSwitch {
    case on
    case off

    mutating func toggle() {
        self = (self == .on) ? .off : .on
    }
}

var light = LightSwitch.off
light.toggle()
print("Light:", light)


// MARK: - 13. Enum Conforming to CaseIterable

enum Weekday: CaseIterable {
    case monday, tuesday, wednesday, thursday, friday
}

for day in Weekday.allCases {
    print("Day:", day)
}


// MARK: - 14. Indirect Enum (Recursive)

indirect enum FileSystem {
    case file(String)
    case folder(name: String, contents: [FileSystem])
}

let file = FileSystem.file("notes.txt")
print("Recursive enum created")


// MARK: - 15. Enum Conforming to CustomStringConvertible

enum Role: CustomStringConvertible {
    case admin
    case user

    var description: String {
        switch self {
        case .admin: return "Administrator"
        case .user: return "Regular User"
        }
    }
}

print("Role:", Role.admin)


// MARK: - 16. Enum as Function Parameter

func printDirection(_ direction: Direction) {
    print("Moving:", direction)
}

printDirection(.east)


// MARK: - 17. Enum with Where Clause in Switch

switch temp {
case .celsius(let value) where value > 30:
    print("Hot temperature")
case .celsius:
    print("Moderate temperature")
case .fahrenheit:
    print("Fahrenheit value")
}


// MARK: - 18. Comparing Enums

enum SimpleState {
    case idle
    case loading
}

let currentState = SimpleState.idle
print("Is idle?", currentState == .idle)


// MARK: - 19. Enum with Static Method

enum MathOperation {
    case add, multiply

    static func perform(_ op: MathOperation, _ a: Int, _ b: Int) -> Int {
        switch op {
        case .add: return a + b
        case .multiply: return a * b
        }
    }
}

print("Math result:", MathOperation.perform(.add, 2, 3))


// MARK: - 20. Common Enum Mistake (Non-Exhaustive Switch)

// ❌ This would cause compile error:
//
// switch move {
// case .north:
//     print("Only handling north")
// }
//
// Swift requires exhaustive handling.

print("====== END OF ENUMS CHEAT SHEET ======")
