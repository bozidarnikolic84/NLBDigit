//
//  TransferUseCaseProtocol.swift
//  NLBDigit
//
//  Created by Bozidar Nikolic on 10. 3. 2026..
//

import Foundation

/// Defines the contract for executing a fund transfer between accounts
/// and querying the associated accounts and transaction history.
protocol TransferUseCaseProtocol {
    /// Transfers funds from one account to another.
    /// - Parameters:
    ///   - sourceAccountID: The ID of the account to debit.
    ///   - destinationAccountID: The ID of the account to credit.
    ///   - amount: The amount to transfer (must be > 0).
    /// - Returns: The recorded `Transaction` on success.
    /// - Throws: `TransferError` if validation fails or the transfer cannot be completed.
    func execute(
        from sourceAccountID: String,
        to destinationAccountID: String,
        amount: Decimal
    ) async throws -> Transaction

    /// Returns all accounts sorted alphabetically by holder name.
    func allAccountsSortedByName() -> [Account]

    /// Returns all recorded transactions.
    func allTransactions() -> [Transaction]
}
