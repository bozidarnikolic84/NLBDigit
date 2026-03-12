//
//  TransferSection.swift
//  NLBDigit
//
//  Created by Bozidar Nikolic on 10. 3. 2026..
//

import SwiftUI

struct TransferSection: View {
    @Bindable var viewModel: TransferViewModel

    var body: some View {
        Section("New Transfer") {
            Picker("From", selection: $viewModel.sourceAccountID) {
                Text("Select account").tag("")
                ForEach(viewModel.accounts) { account in
                    Text("\(account.holderName) (\(account.id))").tag(account.id)
                }
            }

            Picker("To", selection: $viewModel.destinationAccountID) {
                Text("Select account").tag("")
                ForEach(viewModel.accounts) { account in
                    Text("\(account.holderName) (\(account.id))").tag(account.id)
                }
            }

            HStack {
                Text("Amount (\(Locale.current.currency?.identifier ?? "EUR"))")
                Spacer()
                TextField("0.00", text: $viewModel.amountText)
                    .keyboardType(.decimalPad)
                    .multilineTextAlignment(.trailing)
                    .frame(maxWidth: 150)
                    .toolbar {
                        ToolbarItemGroup(placement: .keyboard) {
                            Spacer()
                            Button("Done") {
                                UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
                            }
                        }
                    }
            }

            Button {
                Task {
                    await viewModel.executeTransfer()
                }
            } label: {
                if viewModel.isLoading {
                    ProgressView()
                } else {
                    Text("Transfer")
                }
            }
            .disabled(viewModel.isTransferDisabled || viewModel.isLoading)
        }
    }
}

#Preview {
    TransferSection(viewModel: DependencyContainer.sample().makeTransferViewModel())
}
