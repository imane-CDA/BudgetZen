//
//  AddTransactionsView.swift
//  BudgetZen
//
//  Created by Apprenant131 on 01/07/2026.
//

import SwiftUI

struct AddTransactionsView: View {

    @State private var title: String = ""
    @State private var amount: Double = 0.0
    @State private var category: String = ""
    @State private var selectedType: TransactionType? = nil
    @State private var date: String = ""
    @State private var errorMessage:
        (
            title: String, amount: String, type: String, category: String,
            date: String
        ) = (title: "", amount: "", type: "", category: "", date: "")

    var body: some View {

        ScrollView {

            VStack(alignment: .leading, spacing: 34) {

                VStack(alignment: .leading) {
                    Text("Titre")
                        .font(.title3).bold()
                    DividerView()
                    TextField("Ex : Salaire", text: $title)
                    Text(errorMessage.title)
                        .font(.footnote)
                        .foregroundStyle(.red)
                }

                VStack(alignment: .leading) {
                    Text("Montant")
                    DividerView()
                    HStack {
                        TextField(
                            "Ex : 1200",
                            value: $amount,
                            format: .number
                        )
                        Text("€")
                    }
                    Text(errorMessage.amount)
                        .font(.footnote)
                        .foregroundStyle(.red)
                }

                VStack(alignment: .leading) {
                    Text("Catégorie")
                    DividerView()
                    HStack {
                        Text("Choisir une catégorie")
                            .font(.footnote)
                            .foregroundStyle(.secondaryText)
                        Spacer()
                        Picker("Catégorie", selection: $category) {
                            ForEach(filteredCategory, id: \.self) { category in
                                Text(category)
                                    .tag(category)
                            }
                        }
                        .pickerStyle(.menu)
                        .tint(.white)
                    }
                    Text(errorMessage.category)
                        .font(.footnote)
                        .foregroundStyle(.red)
                }

                VStack(alignment: .leading) {
                    Text("Type")
                    DividerView()
                    HStack(alignment: .center) {
                        ForEach(TransactionType.allCases, id: \.self) {
                            i in
                            Button {
                                selectedType = i
                            } label: {
                                Text(i.rawValue)
                                    .font(.callout)
                                    .foregroundStyle(
                                        selectedType == i
                                            ? (i.rawValue == "Dépense"
                                                ? .red : .green)
                                            : .secondaryText
                                    )
                            }
                            .frame(maxWidth: .infinity)
                            .padding(8)
                            .background(
                                Capsule()
                                    .fill(.primaryBackground)
                                    .overlay(
                                        Capsule()
                                            .stroke(
                                                selectedType == i
                                                    ? (i.rawValue == "Dépense"
                                                        ? .red : .green)
                                                    : .secondaryText,
                                                lineWidth: 2
                                            )
                                    )
                            )
                        }
                    }
                    .frame(maxWidth: .infinity)
                    Text(errorMessage.type)
                        .font(.footnote)
                        .foregroundStyle(.red)
                        .padding(.top, 8)
                }

                VStack(alignment: .leading) {
                    Text("Date")
                    DividerView()
                    TextField("Ex : 02/07/2026", text: $date)
                    Text(errorMessage.date)
                        .font(.footnote)
                        .foregroundStyle(.red)
                }

                HStack(alignment: .center) {

                    Spacer()

                    Button {

                        let newTransaction = Transaction(
                            title: title,
                            amount: amount,
                            category: category,
                            type: selectedType,
                            date: date
                        )

                        if errorTransaction(newTransaction) == (
                            title: "", amount: "", type: "", category: "",
                            date: ""
                        ) {

                            appendTransaction(newTransaction)

                            title = ""
                            amount = 0
                            category = ""
                            selectedType = nil
                            date = ""
                            
                            errorMessage = (title: "", amount: "", type: "", category: "",
                                          date: "")
                            
                        } else {

                            errorMessage = errorTransaction(newTransaction)

                        }

                    } label: {

                        Image(systemName: "plus.circle.fill")
                        Text("Ajouter la transaction")
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 40)
                    .padding(8)
                    .foregroundStyle(.white)
                    .background(
                        Capsule()
                            .fill(.indigo)
                    )

                    Spacer()

                }
                .bold()
                .foregroundStyle(.white)

                Spacer()

            }.padding(.horizontal, 18)
        }.scrollIndicators(.hidden)
    }
}

#Preview {
    ZStack {
        Color.primaryBackground
            .ignoresSafeArea()
        AddTransactionsView()
    }
}
