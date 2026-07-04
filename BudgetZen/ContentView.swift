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
    @State private var transactionType: TransactionType? = nil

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

                        HStack {
                            Text("Transactions")
                                .font(.title)
                                .fontWeight(.semibold)
                                .padding(.horizontal)

                                
                                Spacer()
                                
                                Menu {

                                    Button("Tous") {
                                        transactionType = nil
                                    }

                                    Button("Revenus") {
                                        transactionType = .income
                                    }

                                    Button("Dépenses") {
                                        transactionType = .expense
                                    }
                                    
                                } label : {
                                    Image(systemName: "line.3.horizontal.decrease")
                                        .font(.title).bold()
                                        .foregroundStyle(.indigo)
                                }
                            }
                        }

                        TransactionsView(
                            searchText: $searchText,
                            transactionType: $transactionType
                        )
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

            Tab("Statistiques", systemImage: "chart.pie.fill") {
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
                    
                    HStack {
                        
                        Text("Transactions")
                            .font(.title)
                            .fontWeight(.semibold)
                            .padding(.horizontal)

                        
                        Spacer()
                        
                        Menu {
                            
                            Button("Tous") {
                                transactionType = nil
                            }
                            
                            Button("Revenus") {
                                transactionType = .income
                            }
                            
                            Button("Dépenses") {
                                transactionType = .expense
                            }
                            
                        } label : {
                            Image(systemName: "line.3.horizontal.decrease")
                                .font(.title).bold()
                                .foregroundStyle(.indigo)
                        }
                    }
                    
                    TransactionsView(
                        searchText: $searchText,
                        transactionType: $transactionType
                    )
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
