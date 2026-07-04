//
//  TransactionsView.swift
//  BudgetZen
//
//  Created by Apprenant131 on 01/07/2026.
//

import SwiftUI

struct TransactionsView: View {

    @Binding var searchText : String
    @Binding var transactionType : TransactionType?

    var body: some View {

        ScrollView {

            VStack(alignment: .leading, spacing: 16) {

                ForEach(filteredTransactions(mocks, searchText, transactionType)) { transaction in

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
            searchText: .constant(""),
            transactionType : .constant(nil)
        )
    }
}
