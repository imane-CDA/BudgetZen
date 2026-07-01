//
//  WelcomeTitleView.swift
//  BudgetZen
//
//  Created by Apprenant131 on 01/07/2026.
//

import SwiftUI

struct WelcomeTitleView: View {
    var body: some View {

        VStack(alignment: .leading, spacing: 0) {

            Text("Bienvenu Zak !")
                .font(.title)
            Text("Voici un aperçu de votre situation financière.")
                .foregroundStyle(.secondaryText)
        }
    }
}

#Preview {
    WelcomeTitleView()
}
