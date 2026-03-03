//: [Previous](@previous)

import Foundation

var pastaTypesSet = Set<String>()
pastaTypesSet.insert("Tagliatelle")
pastaTypesSet.insert("Fettuccine")
pastaTypesSet.insert("Spaghetti")
pastaTypesSet.insert("Linguine")

pastaTypesSet.remove("Spaghetti")

var pastaTypesSet2 = Set<String>()
pastaTypesSet2.insert("Tortellini")
pastaTypesSet2.insert("Ziti")
pastaTypesSet2.insert("Tagliatelle")
pastaTypesSet2.insert("Lasagna")

let pastaSetUnion = pastaTypesSet.union(pastaTypesSet2)
print(pastaSetUnion)
print(pastaSetUnion.count)

let reservationsInPerson: Set<String> = ["000-345-3441", "000-325-3443"] // let reservationsInPerson: Set = ["000-345-3441", "000-325-3443"] will also work the same
let reservationsOverInternet: Set<String> = ["000-345-6223", "000-345-7223"]
let reservationsOverPhone: Set<String> = ["000-345-3443", "000-345-5223"]

let inPersonAndOverPhone = reservationsInPerson.union(reservationsOverPhone)
print(inPersonAndOverPhone)

var allPhoneNumbers = inPersonAndOverPhone.union(reservationsOverInternet)
print(allPhoneNumbers)

var confirmationCodes: Set = [ "LL3450","LL3451" ]

print("\(allPhoneNumbers.union(confirmationCodes).count)")

confirmationCodes.insert("LL3455")
print(confirmationCodes)

allPhoneNumbers.remove("000-345-3443")
confirmationCodes.remove("LL3451")
print("\(allPhoneNumbers.union(confirmationCodes).count)")


