//
//  AccountRepositoryProtocol.swift
//  NLBDigit
//
//  Created by Bozidar Nikolic on 10. 3. 2026..
//

import Foundation

/// Abstraction for account data access. The Domain layer depends on this
/// protocol; concrete implementations live in the Data layer.
protocol AccountRepositoryProtocol {
    func account(for id: String) -> Account?
    func allAccountsSortedByName() -> [Account]
    func update(_ account: Account)
}
