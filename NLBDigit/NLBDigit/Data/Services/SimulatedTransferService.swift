//
//  SimulatedTransferService.swift
//  NLBDigit
//
//  Created by Bozidar Nikolic on 12. 3. 2026..
//

import Foundation

/// Simulates a remote bank transfer with artificial delay and random failure.
/// Replace this with a real network-backed implementation in production.
final class SimulatedTransferService: TransferServiceProtocol {

    func send(
        from sourceAccountID: String,
        to destinationAccountID: String,
        amount: Decimal
    ) async throws {
        // Simulate network delay
        try await Task.sleep(for: .seconds(2))

        // Simulate random transfer failure (~50% chance)
        if Bool.random() {
            throw TransferError.transferFailed(
                reason: String(localized: "The bank declined the transaction. Please try again.")
            )
        }
    }
}
