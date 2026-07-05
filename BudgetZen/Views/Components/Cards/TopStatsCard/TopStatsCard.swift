//
//  TopStatsCard.swift
//  BudgetZen
//
//  Created by Apprenant131 on 05/07/2026.
//

import SwiftUI

struct TopStatsCard: View {

    let transaction: Transaction = mock

    let type: String
    let total: Double
    let category: String
    let color: Color
    let currency: Bool

    var body: some View {

        HStack {

            VStack(alignment: .leading, spacing: 14) {

                Text(currency ? type : "Catégorie")
                    .font(.headline)

                VStack(alignment: .center) {
                    VStack(alignment: .center) {
                        Text(
                            currency
                                ? "\(String(format: "%.2f", total)) €"
                                : mock.category
                        )
                    }
                    .font(.largeTitle).bold()
                    .foregroundStyle(color)
                }.frame(maxWidth: .infinity)

                Text(currency ? category : "")
                    .font(.footnote)
                    .foregroundStyle(.secondaryText)

            }

            Spacer()

        }
        .frame(maxWidth: .infinity)
        .frame(height: 142)
        .padding(18)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(
                    color.opacity(0.2)
                )
        )
    }
}

#Preview {
    TopStatsCard(
        type: mock.type?.rawValue ?? "N/C",
        total: mock.amount,
        category: mock.category,
        color: .green,
        currency: true,
    )
}
