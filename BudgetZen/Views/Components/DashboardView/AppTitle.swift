//
//  AppTitle.swift
//  BudgetZen
//
//  Created by Apprenant131 on 01/07/2026.
//

import SwiftUI

struct AppTitleView: View {
    var body: some View {
        
        HStack (spacing: 0) {
            Text("Budget")
            Text("Zen")
                .foregroundStyle(.green)
            Spacer()
        }
        .font(.largeTitle).bold()
        .padding(.top)        
    }
}

#Preview {
    AppTitleView()
}
