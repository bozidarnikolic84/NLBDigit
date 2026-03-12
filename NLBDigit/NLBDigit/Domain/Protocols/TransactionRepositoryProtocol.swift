//
//  TransactionRepositoryProtocol.swift
//  NLBDigit
//
//  Created by Bozidar Nikolic on 10. 3. 2026..
//

import Foundation

/// Abstraction for transaction persistence. The Domain layer depends on this
/// protocol; concrete implementations live in the Data layer.
protocol TransactionRepositoryProtocol {
    func record(_ transaction: Transaction)
    func allTransactions() -> [Transaction]
    func transactions(for accountID: String) -> [Transaction]
}
