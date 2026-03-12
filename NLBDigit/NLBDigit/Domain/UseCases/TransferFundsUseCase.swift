//
//  TransferFundsUseCase.swift
//  NLBDigit
//
//  Created by Bozidar Nikolic on 10. 3. 2026..
//

import Foundation

/// Concrete use case that orchestrates a fund transfer between two accounts.
/// Depends only on repository and service protocols — no knowledge of
/// persistence or network details.
final class TransferFundsUseCase: TransferUseCaseProtocol {
    private let accountRepository: AccountRepositoryProtocol
    private let transactionRepository: TransactionRepositoryProtocol
    private let transferService: TransferServiceProtocol

    init(
        accountRepository: AccountRepositoryProtocol,
        transactionRepository: TransactionRepositoryProtocol,
        transferService: TransferServiceProtocol
    ) {
        self.accountRepository = accountRepository
        self.transactionRepository = transactionRepository
        self.transferService = transferService
    }

    // MARK: - Commands
    func execute(
        from sourceAccountID: String,
        to destinationAccountID: String,
        amount: Decimal
    ) async throws -> Transaction {
        let (sourceAccount, destinationAccount) = try validateTransfer(
            from: sourceAccountID,
            to: destinationAccountID,
            amount: amount
        )

        do {
            try await transferService.send(
                from: sourceAccountID,
                to: destinationAccountID,
                amount: amount
            )
        } catch {
            // Record the failed attempt before re-throwing
            let failedTransaction = Transaction(
                sourceAccountID: sourceAccountID,
                destinationAccountID: destinationAccountID,
                amount: amount,
                status: .failed
            )
            transactionRepository.record(failedTransaction)
            throw error
        }

        // Update balances and record atomically — both accounts update
        // together with the transaction record so state stays consistent.
        let debitedSource = sourceAccount.debiting(amount)
        let creditedDestination = destinationAccount.crediting(amount)
        let transaction = Transaction(
            sourceAccountID: sourceAccountID,
            destinationAccountID: destinationAccountID,
            amount: amount
        )

        accountRepository.update(debitedSource)
        accountRepository.update(creditedDestination)
        transactionRepository.record(transaction)

        return transaction
    }

    // MARK: - Queries

    func allAccountsSortedByName() -> [Account] {
        accountRepository.allAccountsSortedByName()
    }

    func allTransactions() -> [Transaction] {
        transactionRepository.allTransactions()
    }

    // MARK: - Validation

    private func validateTransfer(
        from sourceAccountID: String,
        to destinationAccountID: String,
        amount: Decimal
    ) throws -> (source: Account, destination: Account) {
        guard amount > 0 else {
            throw TransferError.invalidAmount
        }

        guard sourceAccountID != destinationAccountID else {
            throw TransferError.sameAccountTransfer
        }

        guard let sourceAccount = accountRepository.account(for: sourceAccountID) else {
            throw TransferError.accountNotFound(accountID: sourceAccountID)
        }
        guard let destinationAccount = accountRepository.account(for: destinationAccountID) else {
            throw TransferError.accountNotFound(accountID: destinationAccountID)
        }

        guard sourceAccount.balance >= amount else {
            throw TransferError.insufficientFunds(
                available: sourceAccount.balance,
                requested: amount
            )
        }

        return (sourceAccount, destinationAccount)
    }
}
