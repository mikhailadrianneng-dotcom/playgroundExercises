//: [Previous](@previous)

import Foundation

print("====== START CLOSURES EXERCISE ======")

var goldBars: Int = 0
let unlockTreasureChest = { (inventory: inout Int) in
        inventory + 100
}

goldBars = unlockTreasureChest(&goldBars)
print(goldBars)

print("====== END CLOSURES EXERCISE ======")

goldBars = 100

func spendTenGoldBars(from inventory: inout Int, completion: (Int) -> Void) {
    inventory -= 10
    completion(inventory)
}

print("You had \(goldBars) gold bars.")

spendTenGoldBars(from: &goldBars) { goldbarsResult in
    print("You spent ten gold bars.")
    print("You have \(goldbarsResult) gold bars.")
}


