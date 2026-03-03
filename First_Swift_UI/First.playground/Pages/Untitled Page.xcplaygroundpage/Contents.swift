//: [Previous](@previous)

import Foundation

class Vegetable {
    var primaryColor: String {
        "Green"
    }
    func sing() {
        print("I'm an awesome vegatable.")
    }
}

class Spinach: Vegetable {}

class Broccoli: Vegetable {
    override func sing() {
        print("\(primaryColor) is my favorite color.")
        super.sing() // this is how you call the parent class original function
        super.sing()
        print("I like the sun.")
    }
}

class Carrot: Vegetable {
    override var primaryColor: String {
        "Orange"
    }
}

let spinach = Spinach()
let broccoli = Broccoli()
let carrot = Carrot()


[spinach, broccoli, carrot].forEach { vegetable in vegetable.sing() }

