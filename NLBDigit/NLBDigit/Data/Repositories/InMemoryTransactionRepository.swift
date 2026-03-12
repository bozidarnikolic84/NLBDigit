//
//  InMemoryTransactionRepository.swift
//  NLBDigit
//
//  Created by Bozidar Nikolic on 10. 3. 2026..
//

import Foundation

/// In-memory implementation of `TransactionRepositoryProtocol`.
/// In a production app this would persist to a database or remote service.
final class InMemoryTransactionRepository: TransactionRepositoryProtocol {
    private var transactions: [Transaction] = []

    func record(_ transaction: Transaction) {
        transactions.append(transaction)
    }

    func allTransactions() -> [Transaction] {
        transactions
    }

    func transactions(for accountID: String) -> [Transaction] {
        transactions
            .filter { $0.sourceAccountID == accountID || $0.destinationAccountID == accountID }
            .sorted { $0.timestamp > $1.timestamp }
    }
}
