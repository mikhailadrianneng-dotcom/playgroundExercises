//: [Previous](@previous)

import Foundation

enum PastaTypes: Int, CaseIterable {
  case spaghetti
  case penne
  case ravioli
  case rigatoni
}

func cookingPerfectPasta(pasta: PastaTypes) {
  let cookingTime = pasta.rawValue
  print("\(pasta) will be perfectly cooked in \(cookingTime) minutes.")
}
cookingPerfectPasta(pasta: .rigatoni)

let totalCaseCount = PastaTypes.allCases.count
print(totalCaseCount)

enum PastaTypesA {
  case spaghetti(cookingTime: Int)
  case penne(cookingTime: Int)
  case ravioli(cookingTime: Int)
  case rigatoni(cookingTime: Int)
}

var checkIfCooked = PastaTypesA.spaghetti(cookingTime: 8)

func checkIfCooked(for pasta: PastaTypesA) {
  switch pasta {
  case .spaghetti(let cookingTime):
    if cookingTime < 8 {
      print("Spaghetti is still not fully cooked...")
    } else {
      print("Spaghetti is cooked, take it out of the water!")
    }

  default: return
  }
}

checkIfCooked(for: .spaghetti(cookingTime: 9))

func checkIfCooked2(for pasta: PastaTypesA) {
  switch pasta {
  case .spaghetti(let cookingTime) where cookingTime >= 8:
    print("Spaghetti is cooked, take it out of the water!")
  default: print("Pasta is not cooked.")
  }
}
checkIfCooked2(for: .spaghetti(cookingTime: 7))

enum Ingredient: String {
  case lettuce = "Romaine Lettuce"
  case croutons = "Salted Croutons"
  case chicken = "Free Range Chicken"
}

let ingredient: Ingredient = .lettuce

switch ingredient {
case .lettuce:
  print("We use \(ingredient.rawValue) that has the richest flavor from all the lettuces")
case .croutons:
  print("Our \(ingredient.rawValue) makes sure we do not have to use additional salt in our salads")
case .chicken: print("Our meals tastes better with \(ingredient.rawValue) to raise the quality")
}

enum RecipeInformation {
    case allergens(information: String)
}

let recipeInformation: RecipeInformation = .allergens(information: "Contains gluten and dairy.")

switch recipeInformation {
case .allergens(let information):
    print("The meal includes the following allergens: \(information)")
}
