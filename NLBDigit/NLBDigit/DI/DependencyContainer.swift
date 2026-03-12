//
//  DependencyContainer.swift
//  NLBDigit
//
//  Created by Bozidar Nikolic on 10. 3. 2026..
//

import Foundation

/// Assembles all dependencies and wires them together.
/// Owns the concrete repository and service instances and produces view models.
final class DependencyContainer {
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

    // MARK: - Use Cases

    func makeTransferUseCase() -> TransferUseCaseProtocol {
        TransferFundsUseCase(
            accountRepository: accountRepository,
            transactionRepository: transactionRepository,
            transferService: transferService
        )
    }

    // MARK: - View Models

    func makeTransferViewModel() -> TransferViewModel {
        TransferViewModel(transferUseCase: makeTransferUseCase())
    }

    // MARK: - Sample Configuration

    static func sample() -> DependencyContainer {
        DependencyContainer(
            accountRepository: InMemoryAccountRepository.sample(),
            transactionRepository: InMemoryTransactionRepository(),
            transferService: SimulatedTransferService()
        )
    }
}
