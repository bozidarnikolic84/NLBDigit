//
//  TransferServiceProtocol.swift
//  NLBDigit
//
//  Created by Bozidar Nikolic on 12. 3. 2026..
//

import Foundation

/// Abstracts the external transfer execution (e.g. network call, bank API).
/// The use case delegates the actual "send money" step to this protocol,
/// keeping simulation / network details out of domain logic.
protocol TransferServiceProtocol {
    /// Attempts to execute a transfer and returns whether it succeeded.
    /// - Throws: `TransferError.transferFailed` if the service rejects the transfer.
    func send(
        from sourceAccountID: String,
        to destinationAccountID: String,
        amount: Decimal
    ) async throws
}
