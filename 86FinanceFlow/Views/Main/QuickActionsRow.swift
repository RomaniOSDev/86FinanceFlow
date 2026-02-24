//
//  QuickActionsRow.swift
//  86FinanceFlow
//

import SwiftUI

struct QuickActionsRow: View {
    var onAddExpense: () -> Void
    var onAddIncome: () -> Void
    var onAddGoal: () -> Void
    var onAddBudget: () -> Void

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                QuickActionButton(
                    title: "Add expense",
                    icon: "minus.circle",
                    color: AppColors.expenseAccent,
                    action: onAddExpense
                )
                QuickActionButton(
                    title: "Add income",
                    icon: "plus.circle",
                    color: AppColors.incomeAccent,
                    action: onAddIncome
                )
                QuickActionButton(
                    title: "Add goal",
                    icon: "target",
                    color: AppColors.incomeAccent,
                    action: onAddGoal
                )
                QuickActionButton(
                    title: "Add budget",
                    icon: "creditcard",
                    color: AppColors.expenseAccent,
                    action: onAddBudget
                )
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 8)
        }
    }
}

private struct QuickActionButton: View {
    let title: String
    let icon: String
    let color: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 8) {
                Image(systemName: icon)
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(color)
                Text(title)
                    .font(.caption)
                    .fontWeight(.medium)
                    .foregroundColor(AppColors.expenseAccent)
            }
            .padding(14)
            .frame(width: 130, alignment: .leading)
            .appCardStyle(cornerRadius: 18)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    QuickActionsRow(
        onAddExpense: {},
        onAddIncome: {},
        onAddGoal: {},
        onAddBudget: {}
    )
}

