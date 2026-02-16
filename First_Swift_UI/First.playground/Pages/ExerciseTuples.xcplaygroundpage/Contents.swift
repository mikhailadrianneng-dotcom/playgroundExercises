//: [Previous](@previous)

import Foundation

print("====== START TUPLES EXERCISE ======")

let credentials = ("", -1111)
if credentials.0 == "" || credentials.1 < 0 {
  print("Invalid credentials!")
} else {
  print("The username is \(credentials.0) and the password is \(credentials.1).")
}
let fullCredentials = (password: "pass", passcode: 1111)
if fullCredentials.password == "" || fullCredentials.passcode < 0 {
  print("Invalid credentials!")
} else {
  print("The password is \(fullCredentials.password) and the passcode is \(fullCredentials.passcode).")
}

let dailyTemperature = (day: "Monday", temperature: 70)
print(dailyTemperature.0)
print(dailyTemperature.1)
print(dailyTemperature.day)
print(dailyTemperature.temperature)

print("====== END TUPLES EXERCISE ======")
