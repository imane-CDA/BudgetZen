//
//  Transaction.swift
//  BudgetZen
//
//  Created by Apprenant131 on 01/07/2026.
//

import Foundation

struct Transaction: Identifiable {

    let id = UUID()

    var title: String
    var amount: Double
    var category: String
    var type: TransactionType?
    var date: String

}
