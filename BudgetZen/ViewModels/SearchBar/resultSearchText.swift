//
//  searchBar.swift
//  BudgetZen
//
//  Created by Apprenant131 on 03/07/2026.
//

import Foundation

func resultSearchText (_ transactions : [Transaction], _ searchText: String) -> [Transaction] {
    
    if searchText.isEmpty {
        return mocks
    } else {
        return mocks.filter {
            ($0.title.localizedStandardContains(searchText))
        }
    }
}


//localizedCaseInsensitiveContains : méthode Swift qui permet de
// vérifier si une chaîne de caractères contient une autre chaîne
// sans tenir compte des majuscules/minuscules
// en respectant les règles linguistiques (locale)
