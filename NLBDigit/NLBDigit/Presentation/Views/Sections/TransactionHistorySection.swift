//
//  TransactionHistorySection.swift
//  NLBDigit
//
//  Created by Bozidar Nikolic on 10. 3. 2026..
//

import SwiftUI

struct TransactionHistorySection: View {
    let transactions: [Transaction]

    var body: some View {
        Section("Recent Transactions") {
            ForEach(transactions.reversed()) { transaction in
                VStack(alignment: .leading, spacing: 4) {
                    HStack {
                        Text(transaction.amount, format: .currency(code: Locale.current.currency?.identifier ?? "EUR"))
                            .font(.headline)
                        Spacer()
                        Text(transaction.status.rawValue.capitalized)
                            .font(.caption)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 2)
                            .background(transaction.status == .completed ? Color.green.opacity(0.2) : Color.red.opacity(0.2))
                            .clipShape(Capsule())
                    }
                    Text("\(transaction.sourceAccountID) → \(transaction.destinationAccountID)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Text(transaction.timestamp, style: .date)
                        .font(.caption2)
                        .foregroundStyle(.tertiary)
                }
                .padding(.vertical, 2)
            }
        }
    }
}

#Preview {
    TransactionHistorySection(transactions: [])
}
