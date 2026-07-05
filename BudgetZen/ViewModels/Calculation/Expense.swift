//
//  totalExpense.swift
//  BudgetZen
//
//  Created by Apprenant131 on 01/07/2026.
//

import Foundation

var totalExpense: Double {

    let expenseArray: [Transaction] = mocks.filter {
        $0.type == .expense
    }

    let expenses: [Double] = expenseArray.map { $0.amount }

    return expenses.reduce(0, +)

}

// ------------------------------------------------------------ //

var countExpense: Int {

    let expenseArray: [Transaction] = mocks.filter {
        $0.type == .expense
    }

    return expenseArray.count

}


// ------------------------------------------------------------ //

func everageExpense() -> Double {
    
    return totalExpense / Double(countExpense)
    
}
