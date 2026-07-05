//
//  StatisticsView.swift
//  BudgetZen
//
//  Created by Apprenant131 on 01/07/2026.
//

import SwiftUI

struct StatisticsView: View {
    
    var body: some View {
        
        ScrollView {
            
            VStack(alignment: .leading, spacing: 38) {
                
                VStack (alignment: .leading, spacing: 0) {
                    
                    HelloTitleStatisticsView()
                    
                    MessageTitleStatisticsView()
                }
                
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
                
                HStack(spacing: 20) {
                    
                    DetailStatsCard(
                        title: "Nb revenus",
                        total: Double(countIncome),
                        currency: false,
                        color: .green
                    )
                    
                    DetailStatsCard(
                        title: "Nb dépenses",
                        total: Double(countExpense),
                        currency: false,
                        color: .red
                    )
                    
                }
                
                GlobalStatsCard(
                    title: "Moyenne des dépenses",
                    total: everageExpense(),
                    message: "\(countExpense) dépenses",
                    symbole: "chart.line.downtrend.xyaxis.circle.fill",
                    color: .red,
                    currency: true,
                    border: true
                )
                
                
                GlobalStatsCard(
                    title: "Transactions",
                    total: Double(Int(mocks.count)),
                    message: "\(countIncome) revenus - \(countExpense) dépenses",
                    symbole: "arrow.left.arrow.right.circle.fill",
                    color: .blue,
                    currency: false,
                    border: false
                )
                
                TitleTopStatisticsView()
                
                if let topIncomeTransaction = topIncome(mocks) {
                    TopStatsCard(
                        type: (topIncomeTransaction.type ?? .income).rawValue,
                        total: topIncomeTransaction.amount,
                        category: topIncomeTransaction.category,
                        color: .green,
                        currency: true
                    )
                }
                
                if let topExpenseTransaction = topExpense(mocks) {
                    TopStatsCard(
                        type: (topExpenseTransaction.type ?? .income).rawValue,
                        total: topExpenseTransaction.amount,
                        category: topExpenseTransaction.category,
                        color: .red,
                        currency: true
                    )
                }
                
                if let topCategoryTransaction = topCategory(mocks) {
                    TopStatsCard(
                        type: "Catégorie",
                        total: 0,
                        category: topCategoryTransaction,
                        color: .blue,
                        currency: false
                    )
            }
                
                Spacer()
                
            }.padding(.horizontal, 18)
        } .scrollIndicators(.hidden)
    }

}

#Preview {
    ZStack {
        Color.primaryBackground
            .ignoresSafeArea()
        StatisticsView()
    }
}
