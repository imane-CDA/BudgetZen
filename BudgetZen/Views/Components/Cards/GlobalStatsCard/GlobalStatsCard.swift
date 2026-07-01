//
//  GlobalStatsCard.swift
//  BudgetZen
//
//  Created by Apprenant131 on 01/07/2026.
//

import SwiftUI

struct GlobalStatsCard: View {

    let title: String
    let total: Double
    let message: String
    let symbole: String
    let color: Color
    var currency : Bool

    var body: some View {

        HStack {

            VStack(alignment: .leading, spacing: 14) {

                Text(title)
                    .font(.headline)

                Text(String(format: (currency ? "%.2f" : "%.0f" ), total) + (currency ? " €" : ""))
                    .font(.largeTitle).bold()
                    .foregroundStyle(color)
                

                Text(message)
                    .font(.footnote)
                    .foregroundStyle(.secondaryText)

            }

            Spacer()

            Image(systemName: symbole)
                .font(.system(size: 70))
                .foregroundStyle(color)

        }
        .frame(maxWidth: .infinity)
        .frame(height: 142)
        .padding(18)
        .background(
            color.opacity(0.2)
                .clipShape(.rect(cornerRadius: 16))

        )

    }
}

#Preview {
    GlobalStatsCard(
        title: "Solde actuel",
        total: currentAmount,
        message: verificationAmount(currentAmount),
        symbole: "creditcard.circle.fill",
        color: .green,
        currency: true
    )
}
