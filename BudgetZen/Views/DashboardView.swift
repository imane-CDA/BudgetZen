//
//  DashboardView.swift
//  BudgetZen
//
//  Created by Apprenant131 on 01/07/2026.
//

import SwiftUI

struct DashboardView: View {

    var body: some View {
        
        VStack(alignment: .leading, spacing: 38) {

            AppTitleView()

            WelcomeTitleView()

            GlobalStatsCard(
                title: "Solde actuel",
                total: currentAmount,
                message: verificationAmount(currentAmount),
                symbole: "creditcard.circle.fill",
                color: .green,
                currency: true,
                border: false
            )

            HStack(spacing: 20) {

                DetailStatsCard(
                    title: "Total revenus",
                    total: totalAmount,
                    currency: true,
                    color: .green
                )

                DetailStatsCard(
                    title: "Total dépenses",
                    total: totalExpense,
                    currency: true,
                    color: .red
                )

            }

            GlobalStatsCard(
                title: "Transactions",
                total: Double(Int(mocks.count)),
                message: "\(countIncome) revenus - \(countExpense) dépenses",
                symbole: "arrow.left.arrow.right.circle.fill",
                color: .blue,
                currency: false,
                border: false
            )

            Spacer()

        }.padding(.horizontal, 18)

    }
}

#Preview {
    ZStack {
        Color.primaryBackground
            .ignoresSafeArea()

        DashboardView()
    }
}
