//: [Previous](@previous)

import Foundation

//: [Next](@next)
var goldBars: Int = 0

func unlockTreasureChest(_ inventory: Int) -> Int {
    return inventory + 100
}

//goldBars = unlockTreasureChest(goldBars)
//print(goldBars)

func incrementInventory(_ inventory: inout Int, by amount: Int = 100) {
    inventory += amount
}

incrementInventory(&goldBars)
print(goldBars)
incrementInventory(&goldBars)
print(goldBars)
incrementInventory(&goldBars)
print(goldBars)
incrementInventory(&goldBars, by: 300)
print(goldBars)
incrementInventory(&goldBars, by: 50)
print(goldBars)

print("====== END OF EXERCISE FUNCTIONS CHEAT SHEET ======")
