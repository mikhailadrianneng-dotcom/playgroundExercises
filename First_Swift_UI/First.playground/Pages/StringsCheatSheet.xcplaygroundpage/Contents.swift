//: [Previous](@previous)

import Foundation

print("====== SWIFT STRING CHEAT SHEET ======")

let text = "Hello, Swift World!"
let empty = ""

// MARK: - 1. Basic Properties

print("Is empty:", empty.isEmpty)
print("Character count:", text.count)


// MARK: - 2. Prefix & Suffix

print("Has prefix 'Hello':", text.hasPrefix("Hello"))
print("Has suffix '!':", text.hasSuffix("!"))


// MARK: - 3. Case Conversion

print("Uppercased:", text.uppercased())
print("Lowercased:", text.lowercased())
print("Capitalized:", text.capitalized)


// MARK: - 4. Contains & Search

print("Contains 'Swift':", text.contains("Swift"))

if let range = text.range(of: "Swift") {
    print("Found 'Swift' at range:", range)
}


// MARK: - 5. Replacing Text

let replaced = text.replacingOccurrences(of: "Swift", with: "iOS")
print("Replaced:", replaced)


// MARK: - 6. Splitting Strings

let csv = "apple,banana,orange"
let fruits = csv.split(separator: ",")
print("Split result:", fruits)


// MARK: - 7. Joining Strings

let joined = fruits.joined(separator: " | ")
print("Joined:", joined)


// MARK: - 8. Trimming Whitespace & Newlines

let messy = "   Hello Swift   \n"
let trimmed = messy.trimmingCharacters(in: .whitespacesAndNewlines)
print("Trimmed:", trimmed)


// MARK: - 9. String Interpolation

let language = "Swift"
let version = 5.9
print("Using \(language) version \(version)")


// MARK: - 10. Accessing Characters

for char in text {
    print(char, terminator: " ")
}
print()


// MARK: - 11. String Indexing (IMPORTANT)

let firstIndex = text.startIndex
let firstChar = text[firstIndex]
print("First character:", firstChar)

let lastIndex = text.index(before: text.endIndex)
let lastChar = text[lastIndex]
print("Last character:", lastChar)


// MARK: - 12. Substrings

let start = text.index(text.startIndex, offsetBy: 7)
let end = text.index(start, offsetBy: 5)
let substring = text[start..<end]
print("Substring:", substring)


// MARK: - 13. Inserting & Removing

var mutableText = "Hello World"

mutableText.insert("!", at: mutableText.endIndex)
print("After insert:", mutableText)

mutableText.remove(at: mutableText.index(before: mutableText.endIndex))
print("After remove:", mutableText)


// MARK: - 14. Appending

var greeting = "Hello"
greeting.append(", Swift")
print("Appended:", greeting)


// MARK: - 15. Comparing Strings

let a = "swift"
let b = "Swift"

print("Equal:", a == b)
print("Case insensitive equal:",
      a.lowercased() == b.lowercased())


// MARK: - 16. Unicode & Scalars

let emoji = "👋🌍"
print("Emoji count:", emoji.count)

for scalar in emoji.unicodeScalars {
    print("Unicode scalar:", scalar)
}


// MARK: - 17. Regular Expressions (Basic)

let email = "test@example.com"
let emailRegex = #"^\S+@\S+\.\S+$"#

let isValidEmail = email.range(of: emailRegex,
                               options: .regularExpression) != nil
print("Valid email:", isValidEmail)


// MARK: - 18. Localization-Friendly Formatting

let number = 1234567
let formatter = NumberFormatter()
formatter.numberStyle = .decimal

let formatted = formatter.string(from: NSNumber(value: number)) ?? ""
print("Formatted number:", formatted)


// MARK: - 19. Multiline Strings

let multiline = """
Swift is powerful.
Swift is fast.
Swift is safe.
"""
print(multiline)


// MARK: - 20. Checking Character Sets

let password = "abc123"
let hasNumbers = password.rangeOfCharacter(from: .decimalDigits) != nil
print("Password has numbers:", hasNumbers)


print("====== END OF STRING CHEAT SHEET ======")
