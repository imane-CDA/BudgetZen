//
//  RowTransactionsView.swift
//  BudgetZen
//
//  Created by Apprenant131 on 02/07/2026.
//

import SwiftUI

struct RowTransactionsView: View {

    let transation: Transaction

    var body: some View {

        VStack(spacing: 8) {

            Divider()
                .frame(height: 0.5)
                .background(Color.secondaryText).opacity(0.2)
                .padding(.bottom, 8)

            HStack {

                Text(transation.title)

                Spacer()

                Text(transation.type.rawValue)
                    .font(.footnote).bold()
                    .frame(width: 81)
                    .frame(height: 24)
                    .background(
                        Capsule()
                            .foregroundStyle(
                                transation.type == .expense ? .red : .green
                            )
                    )
            }

            HStack {

                Text("\(transation.category) - \(transation.date)")
                    .font(.footnote)
                    .foregroundStyle(.secondaryText)

                Spacer()

                Text(
                    "\(transation.type == .expense ? "-" : "+") \(String(format: "%.2f", transation.amount)) €"
                )
                .font(.title3).bold()
                .foregroundStyle(
                    transation.type == .expense ? .red : .green
                )
            }
        }
        .frame(maxWidth: .infinity)
        .frame(height: 68)
        .padding(.bottom, 0)
    }
}

#Preview {
    ZStack {
        Color.primaryBackground
            .ignoresSafeArea()
        RowTransactionsView(transation: Transaction.mock)
    }
}
