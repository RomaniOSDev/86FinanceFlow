//
//  AddTransactionViewModel.swift
//  86FinanceFlow
//

import Foundation
import SwiftUI
import Combine

@MainActor
final class AddTransactionViewModel: ObservableObject {
    @Published var transactionType: TransactionType
    @Published var amount: String = ""
    @Published var category: Category?
    @Published var date: Date = Date()
    @Published var comment: String = ""

    init(initialType: TransactionType = .expense) {
        self.transactionType = initialType
    }

    var isValid: Bool {
        guard let value = Double(amount.replacingOccurrences(of: ",", with: ".")), value > 0 else { return false }
        return category != nil
    }

    private var categoriesForType: [Category] {
        switch transactionType {
        case .income: return DefaultCategories.income
        case .expense, .transfer: return DefaultCategories.expense
        }
    }

    var incomeCategories: [Category] { DefaultCategories.income }
    var expenseCategories: [Category] { DefaultCategories.expense }

    func categories(for type: TransactionType) -> [Category] {
        type == .income ? incomeCategories : expenseCategories
    }

    func saveTransaction() -> Transaction? {
        guard let value = Double(amount.replacingOccurrences(of: ",", with: ".")), value > 0,
              let category = category else { return nil }
        let transaction = Transaction(
            type: transactionType,
            amount: value,
            category: category,
            date: date,
            comment: comment.isEmpty ? nil : comment
        )
        return transaction
    }

    func reset() {
        amount = ""
        category = nil
        date = Date()
        comment = ""
        transactionType = .expense
    }
}
