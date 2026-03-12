//
//  InMemoryAccountRepository.swift
//  NLBDigit
//
//  Created by Bozidar Nikolic on 10. 3. 2026..
//

import Foundation

/// In-memory implementation of `AccountRepositoryProtocol`.
/// In a production app this would be backed by Core Data, a network API, etc.
final class InMemoryAccountRepository: AccountRepositoryProtocol {
    private var accounts: [String: Account]

    init(accounts: [Account] = []) {
        self.accounts = Dictionary(uniqueKeysWithValues: accounts.map { ($0.id, $0) })
    }

    func account(for id: String) -> Account? {
        accounts[id]
    }

    func allAccountsSortedByName() -> [Account] {
        accounts.values.sorted { $0.holderName < $1.holderName }
    }

    func update(_ account: Account) {
        accounts[account.id] = account
    }

    // MARK: - Sample Data

    static func sample() -> InMemoryAccountRepository {
        InMemoryAccountRepository(accounts: [
            Account(id: "ACC001", holderName: "Marko Petrović", balance: 15_000.00),
            Account(id: "ACC002", holderName: "Ana Jovanović", balance: 8_500.50),
            Account(id: "ACC003", holderName: "Nikola Stojanović", balance: 23_750.75),
        ])
    }
}
