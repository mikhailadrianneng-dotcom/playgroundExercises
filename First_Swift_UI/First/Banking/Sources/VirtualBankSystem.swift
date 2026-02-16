//
//  Banking.swift
//  Banking
//
//  Created by mikhail.adrianne.ng@accenture.com on 2/13/26.
//

import Foundation

public class VirtualBankSystem {
    public var isOpened: Bool = true
    public var accountType: String = ""
    
    // Public initializer
    public init() {}
    
    public func welcomeCustomer() {
        print("Welcome to your virtual bank system.")
    }
    
    public func onboardCustomerAccountOpening() {
        print("What kind of account would you like to open?")
        print("1. Debit account")
        print("2. Credit account")
    }
    
    public func makeAccount(numberPadKey: Int) {
        switch numberPadKey {
        case 1:
            accountType = "debit"
        case 2:
            accountType = "credit"
        default:
            print("Invalid input:\(numberPadKey)")
        }
        print("The selected option is...\(numberPadKey)")
        print("You have opened a \(accountType) account.")
    }
    
    public func generateUserAccount() {
        repeat {
            let input = Int.random(in: 1...3)
            welcomeCustomer()
            onboardCustomerAccountOpening()
            if (input == 1 || input == 2) {
                makeAccount(numberPadKey: input)
                break
            }
        } while accountType.isEmpty
    }
    
    public func transferMoney(
        transferType: String,
        transferAmount: Int,
        bankAccount: inout BankAccount)
    {
        switch transferType {
        case "withdraw":
            if accountType == "credit" {
                bankAccount.creditWithdraw(transferAmount)
            } else if accountType == "debit" {
                bankAccount.debitWithdraw(transferAmount)
            }
        case "deposit":
            if accountType == "credit" {
                bankAccount.creditDeposit(transferAmount)
            } else if accountType == "debit" {
                bankAccount.debitDeposit(transferAmount)
            }
        default:
            print("Unknown transfer type")
            break
        }
    }
    
    public func checkBalance(bankAccount: BankAccount) {
        switch accountType {
        case "credit":
            print(bankAccount.creditBalanceInfo)
        case "debit":
            print(bankAccount.debitBalanceInfo)
        default:
            print("Unknown account type")
            break
        }
    }
}
