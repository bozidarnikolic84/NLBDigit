//
//  Transaction.swift
//  NLBDigit
//
//  Created by Bozidar Nikolic on 10. 3. 2026..
//

import Foundation

/// Domain entity recording a completed fund transfer for audit purposes.
struct Transaction: Identifiable, Equatable {
    let id: UUID
    let sourceAccountID: String
    let destinationAccountID: String
    let amount: Decimal
    let timestamp: Date
    let status: TransactionStatus

    init(
        id: UUID = UUID(),
        sourceAccountID: String,
        destinationAccountID: String,
        amount: Decimal,
        timestamp: Date = Date(),
        status: TransactionStatus = .completed
    ) {
        self.id = id
        self.sourceAccountID = sourceAccountID
        self.destinationAccountID = destinationAccountID
        self.amount = amount
        self.timestamp = timestamp
        self.status = status
    }
}

enum TransactionStatus: String, Equatable {
    case completed
    case failed
}
