//: [Previous](@previous)

import Foundation
// MARK: For in Loop
let numberPlate = "WW87GP"
for character in numberPlate {
  print("character is = \(character)")
}

for dice in 1...6 {
    print("Roll a \(dice).")
}

// MARK: While Loop
var firstDice = Int.random(in: 1...6)
var secondDice = Int.random(in: 1...6)
while firstDice != secondDice {
  firstDice = Int.random(in: 1...6)
  secondDice = Int.random(in: 1...6)
}
print("You rolled a double \(firstDice).")

// MARK: Repeat While Loop
print("========START OF REPEAT WHILE LOOP=========")
var unoDice = 0
var segundaDice = 0
repeat {
    unoDice = Int.random(in: 1...6)
    segundaDice = Int.random(in: 1...6)
} while unoDice != segundaDice
print("You rolled a double \(unoDice).")
