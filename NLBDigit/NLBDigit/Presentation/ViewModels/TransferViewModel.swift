//
//  TransferViewModel.swift
//  NLBDigit
//
//  Created by Bozidar Nikolic on 10. 3. 2026..
//

import Foundation
import Observation

/// Presentation-layer view model that bridges the UI with the domain use case.
/// The view model depends only on `TransferUseCaseProtocol` — it has no direct
/// knowledge of repositories or services.
@Observable
final class TransferViewModel {
    // MARK: - Form State

    var sourceAccountID = ""
    var destinationAccountID = ""
    var amountText = ""
    var alertMessage = ""
    var showAlert = false
    private(set) var transferSucceeded = false
    private(set) var isLoading = false

    // MARK: - Derived State

    var accounts: [Account] {
        transferUseCase.allAccountsSortedByName()
    }

    var transactions: [Transaction] {
        transferUseCase.allTransactions()
    }

    var isTransferDisabled: Bool {
        sourceAccountID.isEmpty || destinationAccountID.isEmpty || amountText.isEmpty
    }

    // MARK: - Dependencies

    private let transferUseCase: TransferUseCaseProtocol

    init(transferUseCase: TransferUseCaseProtocol) {
        self.transferUseCase = transferUseCase
    }

    // MARK: - Actions

    func executeTransfer() async {
        guard let amount = Decimal(string: amountText, locale: Locale.current) else {
            presentAlert(message: String(localized: "Please enter a valid numeric amount."), success: false)
            return
        }

        isLoading = true
        do {
            let transaction = try await transferUseCase.execute(
                from: sourceAccountID,
                to: destinationAccountID,
                amount: amount
            )
            presentAlert(
                message: String(localized: "Transfer of \(String(describing: transaction.amount)) \(Locale.current.currency?.identifier ?? "EUR") completed successfully."),
                success: true
            )
        } catch {
            presentAlert(message: error.localizedDescription, success: false)
        }
        isLoading = false
    }

    func handleAlertDismissed() {
        if transferSucceeded {
            resetForm()
        }
    }

    // MARK: - Private

    private func resetForm() {
        sourceAccountID = ""
        destinationAccountID = ""
        amountText = ""
    }

    private func presentAlert(message: String, success: Bool) {
        alertMessage = message
        transferSucceeded = success
        showAlert = true
    }
}
