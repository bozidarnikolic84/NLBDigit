//
//  TransferError.swift
//  NLBDigit
//
//  Created by Bozidar Nikolic on 10. 3. 2026..
//

import Foundation

/// Domain errors that can occur during a fund transfer operation.
enum TransferError: LocalizedError, Equatable {
    case accountNotFound(accountID: String)
    case insufficientFunds(available: Decimal, requested: Decimal)
    case invalidAmount
    case sameAccountTransfer
    case transferFailed(reason: String)

    var errorDescription: String? {
        switch self {
        case .accountNotFound(let accountID):
            String(localized: "Account not found: \(accountID)")
        case .insufficientFunds(let available, let requested):
            String(localized: "Insufficient funds. Available: \(String(describing: available)), requested: \(String(describing: requested))")
        case .invalidAmount:
            String(localized: "Transfer amount must be greater than zero.")
        case .sameAccountTransfer:
            String(localized: "Source and destination accounts must be different.")
        case .transferFailed(let reason):
            String(localized: "Transfer failed: \(reason)")
        }
    }
}
