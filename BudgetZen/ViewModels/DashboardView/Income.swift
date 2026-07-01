//
//  Income.swift
//  BudgetZen
//
//  Created by Apprenant131 on 01/07/2026.
//

import Foundation

// ------------------------------------------------------------ //

var countIncome: Int {

    let amountArray: [Transaction] = transactions.filter { $0.type == .income }

    return amountArray.count

}
