//
//  ContentView.swift
//  NLBDigit
//
//  Created by Bozidar Nikolic on 9. 3. 2026..
//

import SwiftUI

struct ContentView: View {
    @State private var viewModel: TransferViewModel

    init(container: DependencyContainer = .sample()) {
        _viewModel = State(initialValue: container.makeTransferViewModel())
    }

    var body: some View {
        TransferView(viewModel: viewModel)
    }
}

#Preview {
    ContentView()
}
