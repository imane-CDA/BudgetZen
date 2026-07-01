//
//  Transaction + Mock.swift
//  BudgetZen
//
//  Created by Apprenant131 on 01/07/2026.
//

import Foundation

extension Transaction {

    static var mock: Transaction {
        Transaction(
            title: "Salaire",
            amount: 1200,
            category: "Travail",
            type: .income,
            date: "18/06/2026"
        )
    }

    static var mocks: [Transaction] {
        [
            // REVENUS (7)

            Transaction(
                title: "Salaire",
                amount: 1200,
                category: "Travail",
                type: .income,
                date: "18/06/2026"
            ),

            Transaction(
                title: "Vente occasion",
                amount: 50,
                category: "Autre",
                type: .income,
                date: "16/06/2026"
            ),

            Transaction(
                title: "Prime",
                amount: 300,
                category: "Travail",
                type: .income,
                date: "10/06/2026"
            ),

            Transaction(
                title: "Freelance",
                amount: 450,
                category: "Travail",
                type: .income,
                date: "08/06/2026"
            ),

            Transaction(
                title: "Remboursement",
                amount: 75,
                category: "Autre",
                type: .income,
                date: "05/06/2026"
            ),

            Transaction(
                title: "Cadeau",
                amount: 100,
                category: "Famille",
                type: .income,
                date: "02/06/2026"
            ),

            Transaction(
                title: "Vente meuble",
                amount: 180,
                category: "Autre",
                type: .income,
                date: "01/06/2026"
            ),

            // DÉPENSES (5)

            Transaction(
                title: "Courses",
                amount: 85,
                category: "Alimentation",
                type: .expense,
                date: "18/06/2026"
            ),

            Transaction(
                title: "Netflix",
                amount: 14,
                category: "Loisir",
                type: .expense,
                date: "17/06/2026"
            ),

            Transaction(
                title: "Essence",
                amount: 60,
                category: "Transport",
                type: .expense,
                date: "15/06/2026"
            ),

            Transaction(
                title: "Restaurant",
                amount: 35,
                category: "Loisir",
                type: .expense,
                date: "12/06/2026"
            ),

            Transaction(
                title: "Électricité",
                amount: 90,
                category: "Maison",
                type: .expense,
                date: "09/06/2026"
            ),
        ]
    }
}
