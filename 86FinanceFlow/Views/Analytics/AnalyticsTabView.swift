//
//  AnalyticsTabView.swift
//  86FinanceFlow
//

import SwiftUI

struct AnalyticsTabView: View {
    @ObservedObject var viewModel: FinanceViewModel

    @State private var showAddBudget = false
    @State private var showAddGoal = false
    @State private var editingBudget: Budget?

    var body: some View {
        TabView {
            CategoryBreakdownView(transactions: viewModel.monthlyTransactions)
            BalanceTrendView(transactions: viewModel.transactions)
            BudgetsView(
                budgets: viewModel.budgets,
                transactions: viewModel.transactions,
                onAddBudget: { showAddBudget = true },
                onEditBudget: { budget in editingBudget = budget }
            )
            GoalsView(
                goals: viewModel.goals,
                onAddGoal: { showAddGoal = true },
                onUpdateGoal: { updated in
                    viewModel.updateGoal(updated)
                }
            )
        }
        .tabViewStyle(.page)
        .indexViewStyle(.page(backgroundDisplayMode: .always))
        .background(AppColors.background)
        .sheet(isPresented: $showAddBudget) {
            AddBudgetView { budget in
                viewModel.addBudget(budget)
            }
        }
        .sheet(item: $editingBudget) { budget in
            AddBudgetView(existingBudget: budget) { updated in
                viewModel.updateBudget(updated)
            }
        }
        .sheet(isPresented: $showAddGoal) {
            AddGoalView { goal in
                viewModel.addGoal(goal)
            }
        }
    }
}
