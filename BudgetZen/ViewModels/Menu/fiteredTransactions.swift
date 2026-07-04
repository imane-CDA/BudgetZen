//
//  fiteredTransaction.swift
//  BudgetZen
//
//  Created by Apprenant131 on 04/07/2026.
//

import Foundation


func filteredTransactions(_ transactions: [Transaction], _ searchText: String, _ transactionType : TransactionType?) -> [Transaction] {

    let searchTransactions = resultSearchText(transactions, searchText)

    if let transactionType {
        return searchTransactions.filter { $0.type == transactionType }
    } else {
        return searchTransactions
    }

}
