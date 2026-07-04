//
//  AddTransactions.swift
//  BudgetZen
//
//  Created by Apprenant131 on 02/07/2026.
//

import Foundation

var filteredCategory: [String] {

    Array(Set(mocks.map { $0.category }))

}

// ------------------------------------ //             // retour --> clés + ":" + type de la valeur

func errorTransaction(_ transaction: Transaction) -> (
    title: String, amount: String, type: String, category: String, date: String
) {

    //  Déclaration des variables contenant les valeurs de mes clés
    var title: String = ""
    var amount: String = ""
    var type: String = ""
    var category: String = ""
    var date: String = ""

    // CONDITIONS :
    // Assignation des valeurs de mes clés

    if transaction.title.isEmpty {
        title = "Veuillez saisir un titre de transaction."
    }

    if transaction.amount <= 0 {
        amount = "Votre montant doit être supérieur à 0."
    }

    if transaction.type == nil {
        type = "Le type de la transaction doit être sélectionner."
    }

    if transaction.category.isEmpty {
        category = "La catégorie de la transaction doit être sélectionner."

    }

    if transaction.date.isEmpty {
        date = "Veuillez saisir une date."
    }

    // retourne clé / valeur
    return (
        title: title, amount: amount, type: type, category: category, date: date
    )

}

// ------------------------------------ //

func appendTransaction(_ transaction: Transaction) {

    mocks.append(transaction)
    
    print("ok")

}
