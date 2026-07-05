//
//  messageAdvice.swift
//  BudgetZen
//
//  Created by Apprenant131 on 05/07/2026.
//

import Foundation


func messageAdvice(_ transactions : [Transaction]) -> String {
 
    let result = transactions.map { $0.amount }.reduce(0, +)
    
    if result > 0 {
        return "Bonne gestion de votre budget."
    } else {
        return "Attention, votre budget est négatif."
    }
    
}
