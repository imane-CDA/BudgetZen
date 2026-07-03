//
//  DividerView.swift
//  BudgetZen
//
//  Created by Apprenant131 on 02/07/2026.
//

import SwiftUI

struct DividerView: View {
    var body: some View {
        
        Divider()
            .frame(height: 0.5)
            .background(Color.secondaryText).opacity(0.2)
            .padding(.bottom, 8)
        
    }
}

#Preview {
    DividerView()
}
