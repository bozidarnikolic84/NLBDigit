//
//  TransferView.swift
//  NLBDigit
//
//  Created by Bozidar Nikolic on 10. 3. 2026..
//

import SwiftUI


struct TransferView: View {
    @Bindable var viewModel: TransferViewModel

    var body: some View {
        NavigationStack {
            Form {
                AccountsSection(accounts: viewModel.accounts)
                TransferSection(viewModel: viewModel)
                if !viewModel.transactions.isEmpty {
                    TransactionHistorySection(transactions: viewModel.transactions)
                }
            }
            .navigationTitle("Transfer Funds")
            .alert(viewModel.alertMessage, isPresented: $viewModel.showAlert) {
                Button("OK") {
                    viewModel.handleAlertDismissed()
                }
            }
        }
    }
}

#Preview {
    TransferView(viewModel: DependencyContainer.sample().makeTransferViewModel())
}
