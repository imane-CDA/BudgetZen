//
//  TransactionsView.swift
//  BudgetZen
//
//  Created by Apprenant131 on 01/07/2026.
//

import SwiftUI

struct TransactionsView: View {


    var body: some View {

        ScrollView {

            VStack(alignment: .leading, spacing: 16) {

                ForEach(mocks) { transaction in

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
        TransactionsView()
    }
}
