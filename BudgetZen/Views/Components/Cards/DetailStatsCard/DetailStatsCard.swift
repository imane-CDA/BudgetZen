//
//  DetailStatsCard.swift
//  BudgetZen
//
//  Created by Apprenant131 on 01/07/2026.
//

import SwiftUI

struct DetailStatsCard: View {
    
    let title: String
    let total : Double
    var currency : Bool
    let color: Color

    
    var body: some View {

        VStack (spacing: 22) {

            Text(title)
                .font(.headline)

            Text(String(format: (currency ? "%.2f" : "%.0f" ), total) + (currency ? " €" : ""))
                .font(.title2).bold()
                .foregroundStyle(color)

        }
        .frame(maxWidth: .infinity)
        .frame(height: 98)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .stroke(color, lineWidth: 2)
        )
    }
}

#Preview {
    ZStack {
        Color.primaryBackground
            .ignoresSafeArea()
        DetailStatsCard(
            title : "Total revenus",
            total :  totalAmount,
            currency: true,
            color : .green
        )
    }
}
