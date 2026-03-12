//
//  AccountsSection.swift
//  NLBDigit
//
//  Created by Bozidar Nikolic on 10. 3. 2026..
//

import SwiftUI

struct AccountsSection: View {
    let accounts: [Account]

    var body: some View {
        Section("Accounts") {
            ForEach(accounts) { account in
                HStack {
                    VStack(alignment: .leading) {
                        Text(account.holderName)
                            .font(.headline)
                        Text(account.id)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                    Text(account.balance, format: .currency(code: Locale.current.currency?.identifier ?? "EUR"))
                        .font(.subheadline)
                        .monospacedDigit()
                }
            }
        }
    }
}

#Preview {
    AccountsSection(accounts: [Account(id: "ACC001", holderName: "Marko Petrović", balance: 15_000.00)])
}
