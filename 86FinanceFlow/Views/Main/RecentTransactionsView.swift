//
//  RecentTransactionsView.swift
//  86FinanceFlow
//

import SwiftUI

struct RecentTransactionsView: View {
    let transactions: [Transaction]
    var onDelete: ((Transaction) -> Void)?

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Recent transactions")
                .appSectionTitleStyle()
                .padding(.horizontal, 20)

            if transactions.isEmpty {
                Text("Tap + to add a transaction")
                    .font(.subheadline)
                    .foregroundColor(AppColors.expenseAccent.opacity(0.6))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 24)
            } else {
                List {
                    ForEach(transactions) { transaction in
                        TransactionRowView(transaction: transaction, onDelete: onDelete)
                            .listRowInsets(EdgeInsets(top: 6, leading: 16, bottom: 6, trailing: 16))
                            .listRowBackground(Color.clear)
                            .listRowSeparator(.hidden)
                            .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                                if let onDelete = onDelete {
                                    Button(role: .destructive, action: { onDelete(transaction) }) {
                                        Label("Delete", systemImage: "trash")
                                    }
                                }
                            }
                    }
                }
                .listStyle(.plain)
                .scrollContentBackground(.hidden)
            }
        }
        .padding(.bottom, 24)
    }
}

struct TransactionRowView: View {
    let transaction: Transaction
    var onDelete: ((Transaction) -> Void)?

    var body: some View {
        HStack {
            Image(systemName: transaction.category.icon)
                .font(.title3)
                .foregroundColor(transaction.category.color)
                .frame(width: 36, height: 36)
                .background(transaction.category.color.opacity(0.15))
                .clipShape(Circle())

            VStack(alignment: .leading, spacing: 2) {
                Text(transaction.category.name)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundColor(AppColors.expenseAccent)
                if let comment = transaction.comment, !comment.isEmpty {
                    Text(comment)
                        .font(.caption)
                        .foregroundColor(AppColors.expenseAccent.opacity(0.7))
                } else {
                    Text(transaction.date, style: .date)
                        .font(.caption)
                        .foregroundColor(AppColors.expenseAccent.opacity(0.7))
                }
            }

            Spacer()

            Text((transaction.signedAmount >= 0 ? "+" : "") + (currencyFormatter.string(from: NSNumber(value: transaction.signedAmount)) ?? "0"))
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundColor(transaction.signedAmount >= 0 ? AppColors.incomeAccent : AppColors.expenseAccent)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .appCardStyle(cornerRadius: 14)
    }
}

#Preview {
    RecentTransactionsView(transactions: [])
}
