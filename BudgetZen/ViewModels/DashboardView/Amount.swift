//
//  VerificationAmount.swift
//  BudgetZen
//
//  Created by Apprenant131 on 01/07/2026.
//

import SwiftUI

func verificationAmount(_ amount: Double) -> String {

    var message: String

    if amount >= 0 {
        message = "Votre budget est positif."
    } else if amount < 0 {
        message = "Attention, vos dépenses dépassent vos revenus."
    } else {
        message = "Votre budget est équilibré.."
    }
    return message
}

// ------------------------------------------------------------ //

var transactions: [Transaction] = Transaction.mocks

var currentAmount: Double {

    let incomeArray: [Transaction] = transactions.filter {
        $0.type == .income
    }

    let expenseArray: [Transaction] = transactions.filter {
        $0.type == .expense
    }

    let incomes: Double = incomeArray.map { $0.amount }.reduce(0, +)

    let expenses: Double = expenseArray.map { $0.amount }.reduce(0, +)

    return incomes - expenses

}

// ------------------------------------------------------------ //

var totalAmount: Double {

    let incomeArray: [Transaction] = transactions.filter { $0.type == .income }

    let incomes: [Double] = incomeArray.map { $0.amount }

    return incomes.reduce(0, +)

}
