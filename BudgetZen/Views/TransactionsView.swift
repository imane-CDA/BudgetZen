//
//  TransactionsView.swift
//  BudgetZen
//
//  Created by Apprenant131 on 01/07/2026.
//

import SwiftUI

struct TransactionsView: View {

    let transactions: [Transaction]

    var body: some View {

        ScrollView {

            VStack(alignment: .leading, spacing: 16) {

                ForEach(transactions) { transaction in

                    RowTransactionsView(transation: transaction)

                }

            }
            .padding(.horizontal, 18)
        }
    }
}

#Preview {
    ZStack {
        Color.primaryBackground
            .ignoresSafeArea()
        TransactionsView(
            transactions: Transaction.mocks
        )
    }
}
