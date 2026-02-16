//: [Previous](@previous)

import Foundation

print("====== START DICTIONARY EXERCISE ======")
//
//var weeklyTemperatures: [String: Int] = [:]
//weeklyTemperatures = [
//  "Monday": 70, "Tuesday": 75, "Wednesday": 80, "Thursday": 85, "Friday": 90, "Saturday": 95,
//]
//weeklyTemperatures["Monday"]! += 20
//print("The temperature on Monday is \(weeklyTemperatures["Monday"]!)°F.")
//if let temperature = weeklyTemperatures["Sunday"] {
//  print("The temperature on Sunday is \(temperature)°F.")
//} else {
//  weeklyTemperatures["Sunday"] = 100
//  print("The temperature on Sunday is \(weeklyTemperatures["Sunday"]!)°F.")
//}
//if weeklyTemperatures.count == 7 {
//  print("You have access to the weather forecast of the whole week.")
//  weeklyTemperatures = [:]
//  print("Reset weekly temperatures for next week!")
//}

let levelScores = [10, 20, 30, 40, 50, 60, 70]
var gameScore = 0

for level in levelScores.enumerated() {
    print("The score of level \(level.offset + 1) is \(level.element)")
    gameScore += level.element
}
print("The final game score is \(gameScore)")

let weeklyTemperatures = ["Monday": 70, "Tuesday": 75, "Wednesday": 80, "Thursday": 85, "Friday": 90, "Saturday": 95, "Sunday": 100]

for (day, temperature) in weeklyTemperatures {
    print("The current temperature in \(day) is \(temperature)°F.")
}

let days = ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"]
let temperatures = [70, 75, 80, 85, 90, 95, 100]

for index in 0...6 {
  print("The temperature on \(days[index]) is \(temperatures[index])°F.")
}

print("====== END DICTIONARY EXERCISE ======")














