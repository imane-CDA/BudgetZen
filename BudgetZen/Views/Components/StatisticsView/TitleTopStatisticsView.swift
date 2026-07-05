//
//  TitleTopStatisticsView.swift
//  BudgetZen
//
//  Created by Apprenant131 on 05/07/2026.
//

import SwiftUI

struct TitleTopStatisticsView: View {
    var body: some View {
        
        HStack {
            Text("Palmarès")
            Image(systemName: "trophy.fill")
                .foregroundStyle(.yellow)
        } .font(.title).bold()
        
    }
}

#Preview {
    TitleTopStatisticsView()
}
