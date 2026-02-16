//
//  BankAccount.swift
//  Banking
//
//  Created by mikhail.adrianne.ng@accenture.com on 2/13/26.
//

import Foundation

public struct BankAccount {
    public var debitBalance = 0
    public var creditBalance = 0
    public let creditLimit = 100
    
    // Computed properties need to be public as well
    public var debitBalanceInfo: String {
        "Debit balance: $\(debitBalance)"
    }
    
    public var availableCredit: Int {
        creditLimit + creditBalance
    }
    
    public var creditBalanceInfo: String {
        "Available credit: $\(availableCredit)"
    }
    
    // Public initializer
    public init() {}
    
    // Public mutating methods
    public mutating func debitDeposit(_ amount: Int) {
        debitBalance += amount
        print("Deposited $\(amount). \(debitBalanceInfo)")
    }
    
    public mutating func creditDeposit(_ amount: Int) {
        creditBalance += amount
        print("Credit $\(amount). \(creditBalanceInfo)")
        if creditBalance == 0 {
            print("Paid off credit balance.")
        } else if creditBalance > 0 {
            print("Overpaid credit balance.")
        }
    }
    
    public mutating func debitWithdraw(_ amount: Int) {
        if amount > debitBalance {
            print("Insufficient fund to withdraw $\(amount). \(debitBalanceInfo)")
        } else {
            debitBalance -= amount
            print("Debit withdraw: $\(amount). \(debitBalanceInfo)")
        }
    }
    
    public mutating func creditWithdraw(_ amount: Int) {
        if amount > availableCredit {
            print("Insufficient fund to withdraw $\(amount). \(creditBalanceInfo)")
        } else {
            creditBalance -= amount
            print("Credit withdraw: $\(amount). \(creditBalanceInfo)")
        }
    }
}
