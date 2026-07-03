//
//  ContentView.swift
//  BudgetZen
//
//  Created by Apprenant131 on 01/07/2026.
//

import SwiftUI

struct ContentView: View {

    @State var selection: Int = 1
    @State private var searchText: String = ""

    var body: some View {

        TabView {

            Tab("Accueil", systemImage: "house.fill") {
                NavigationStack {
                    DashboardView()
                }
            }

            Tab(
                "Transactions",
                systemImage: "arrow.left.arrow.right.circle.fill"
            ) {
                NavigationStack {

                    VStack(alignment: .leading) {
                        Text("Transactions")
                            .font(.title)
                            .fontWeight(.semibold)
                            .padding(.horizontal)

                        TransactionsView()
                    }
                }
            }

            Tab("Ajouter", systemImage: "plus.circle.fill") {
                NavigationStack {

                    VStack(alignment: .leading) {
                        Text("Ajouter une transaction")
                            .font(.title)
                            .fontWeight(.semibold)
                            .padding(.horizontal)
                            .padding(.bottom, 30)

                        AddTransactionsView()
                    }
                }
            }

            Tab("Statistiques", systemImage: "chart.bar.fill") {
                NavigationStack {

                    VStack(alignment: .leading) {
                        Text("Statistiques")
                            .font(.title)
                            .fontWeight(.semibold)
                            .padding(.horizontal)

                        StatisticsView()
                    }
                }
            }

            Tab("Recherche", systemImage: "magnifyingglass", role: .search) {
                NavigationStack {
                    StatisticsView()
                }
                .searchable(
                    text: $searchText,
                    prompt: "Rechercher une transaction"
                )
            }
        }
        .tint(.indigo)
    }
}

#Preview {
    ZStack {
        Color.primaryBackground
            .ignoresSafeArea()
        ContentView()
    }
}
