//
//  BudgetsView.swift
//  86FinanceFlow
//

import SwiftUI

struct BudgetsView: View {
    let budgets: [Budget]
    let transactions: [Transaction]
    var onAddBudget: () -> Void
    var onEditBudget: (Budget) -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                HStack {
                    Text("Budgets")
                        .appSectionTitleStyle()
                    Spacer()
                    Button(action: onAddBudget) {
                        HStack(spacing: 4) {
                            Image(systemName: "plus.circle.fill")
                            Text("Add")
                        }
                        .font(.subheadline)
                        .foregroundColor(AppColors.incomeAccent)
                    }
                }

                if budgets.isEmpty {
                    Text("No budgets set. Add budgets to track spending.")
                        .foregroundColor(AppColors.expenseAccent.opacity(0.7))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 40)
                } else {
                    ForEach(budgets) { budget in
                        BudgetCardView(
                            budget: budget,
                            transactions: transactions,
                            onTap: { onEditBudget(budget) }
                        )
                    }
                }
            }
            .padding(20)
        }
        .background(AppBackgroundView())
    }
}

struct BudgetCardView: View {
    let budget: Budget
    let transactions: [Transaction]
    var onTap: () -> Void

    private var utilization: Double {
        budget.utilizationPercentage(transactions: transactions)
    }

    private var indicatorColor: Color {
        switch utilization {
        case ..<0.8: return AppColors.incomeAccent
        case 0.8..<0.95: return .orange
        default: return .red
        }
    }

    var body: some View {
        Button(action: onTap) {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Text(budget.categoryID == nil ? "Total" : "Category budget")
                        .font(.subheadline)
                        .fontWeight(.medium)
                        .foregroundColor(AppColors.expenseAccent)
                    Spacer()
                    Text("\(Int(utilization * 100))%")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundColor(indicatorColor)
                }

            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 6)
                        .fill(Color.gray.opacity(0.2))
                        .frame(height: 10)
                    RoundedRectangle(cornerRadius: 6)
                        .fill(indicatorColor)
                        .frame(width: geo.size.width * CGFloat(min(1, utilization)), height: 10)
                }
            }
            .frame(height: 10)

                HStack {
                    Text(currencyFormatter.string(from: NSNumber(value: budget.currentSpending(transactions: transactions))) ?? "0")
                        .font(.caption)
                        .foregroundColor(AppColors.expenseAccent.opacity(0.8))
                    Text(" of ")
                        .font(.caption)
                        .foregroundColor(AppColors.expenseAccent.opacity(0.6))
                    Text(currencyFormatter.string(from: NSNumber(value: budget.amount)) ?? "0")
                        .font(.caption)
                        .foregroundColor(AppColors.expenseAccent.opacity(0.8))
                }
            }
            .padding()
            .appCardStyle(cornerRadius: 16)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    BudgetsView(budgets: [], transactions: [], onAddBudget: {}, onEditBudget: { _ in })
}
