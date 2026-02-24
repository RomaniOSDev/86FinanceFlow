//
//  CategoryBreakdownView.swift
//  86FinanceFlow
//

import SwiftUI

struct CategoryBreakdownView: View {
    let transactions: [Transaction]

    private var expenseByCategory: [(Category, Double)] {
        let expenses = transactions.filter { $0.type == .expense }
        let total = expenses.reduce(0) { $0 + $1.amount }
        guard total > 0 else { return [] }
        let grouped = Dictionary(grouping: expenses, by: { $0.category.id })
        return grouped.compactMap { _, list -> (Category, Double)? in
            guard let cat = list.first?.category else { return nil }
            let sum = list.reduce(0) { $0 + $1.amount }
            return (cat, sum)
        }.sorted { $0.1 > $1.1 }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("Spending by category")
                    .appSectionTitleStyle()

                if expenseByCategory.isEmpty {
                    Text("No expenses this month")
                        .foregroundColor(AppColors.expenseAccent.opacity(0.7))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 40)
                } else {
                    let total = expenseByCategory.reduce(0) { $0 + $1.1 }
                    ForEach(expenseByCategory, id: \.0.id) { category, amount in
                        HStack {
                            Image(systemName: category.icon)
                                .foregroundColor(category.color)
                                .frame(width: 32)
                            Text(category.name)
                                .foregroundColor(AppColors.expenseAccent)
                            Spacer()
                            Text(currencyFormatter.string(from: NSNumber(value: amount)) ?? "0")
                                .fontWeight(.medium)
                                .foregroundColor(AppColors.expenseAccent)
                            Text("\(Int(amount / total * 100))%")
                                .font(.caption)
                                .foregroundColor(AppColors.expenseAccent.opacity(0.7))
                        }
                        .padding()
                        .appCardStyle(cornerRadius: 16)

                        GeometryReader { geo in
                            ZStack(alignment: .leading) {
                                RoundedRectangle(cornerRadius: 4)
                                    .fill(Color.gray.opacity(0.2))
                                    .frame(height: 6)
                                RoundedRectangle(cornerRadius: 4)
                                    .fill(category.color)
                                    .frame(width: geo.size.width * CGFloat(amount / total), height: 6)
                            }
                        }
                        .frame(height: 6)
                    }
                }
            }
            .padding(20)
        }
        .background(AppBackgroundView())
    }
}

#Preview {
    CategoryBreakdownView(transactions: [])
}
