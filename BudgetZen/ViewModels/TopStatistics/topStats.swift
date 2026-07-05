//
//  topStats.swift
//  BudgetZen
//
//  Created by Apprenant131 on 05/07/2026.
//

import Foundation

// .max : retourne un optionel -> déballage

func topIncome(_ transactions: [Transaction]) -> Transaction? {

    let incomeTransactions = transactions.filter { $0.type == .income }

    let topTransaction = incomeTransactions.max { $0.amount < $1.amount }

    return topTransaction
}





func topExpense (_ transactions: [Transaction]) -> Transaction? {
    
    let expenseTransactions = transactions.filter { $0.type == .expense }
    
    let topExpense = expenseTransactions.max { $0.amount < $1.amount }
    
    return topExpense
    
}




func topCategory (_ transactions : [Transaction]) ->  String? {

    let categoryTransactions = transactions.map { $0.category }
    
    let topCategory = categoryTransactions.max { $0 < $1 }
    
    return topCategory
   
}
