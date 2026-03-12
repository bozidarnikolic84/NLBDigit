//
//  Account.swift
//  NLBDigit
//
//  Created by Bozidar Nikolic on 9. 3. 2026..
//

import Foundation

/// Domain entity representing a bank account.
struct Account: Identifiable, Equatable {
    let id: String
    let holderName: String
    private(set) var balance: Decimal

    init(id: String, holderName: String, balance: Decimal) {
        self.id = id
        self.holderName = holderName
        self.balance = balance
    }

    func debiting(_ amount: Decimal) -> Account {
        Account(id: id, holderName: holderName, balance: balance - amount)
    }

    func crediting(_ amount: Decimal) -> Account {
        Account(id: id, holderName: holderName, balance: balance + amount)
    }
}
