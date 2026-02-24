//
//  HomeView.swift
//  86FinanceFlow
//

import SwiftUI

struct HomeView: View {
    @ObservedObject var viewModel: FinanceViewModel
    @State private var showAddTransaction = false
    @State private var showAddBudget = false
    @State private var showAddGoal = false
    @State private var newTransactionType: TransactionType = .expense

    var body: some View {
        ZStack {
            AppBackgroundView()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 16) {
                    BalanceHeaderView(
                        balance: viewModel.currentBalance,
                        monthlyFlow: viewModel.monthlyFlow
                    )

                    VStack(spacing: 16) {
                        FinanceHealthView(score: viewModel.financeHealthScore)

                        QuickActionsRow(
                            onAddExpense: {
                                newTransactionType = .expense
                                showAddTransaction = true
                            },
                            onAddIncome: {
                                newTransactionType = .income
                                showAddTransaction = true
                            },
                            onAddGoal: {
                                showAddGoal = true
                            },
                            onAddBudget: {
                                showAddBudget = true
                            }
                        )

                        QuickAddView(onTap: {
                            newTransactionType = .expense
                            showAddTransaction = true
                        })
                    }
                    .padding(.top, 8)

                    RecentTransactionsView(
                        transactions: viewModel.recentTransactions,
                        onDelete: { viewModel.deleteTransaction($0) }
                    )

                    Spacer(minLength: 40)
                }
            }
        }
        .sheet(isPresented: $showAddTransaction) {
            AddTransactionView(initialType: newTransactionType) { transaction in
                viewModel.addTransaction(transaction)
            }
        }
        .sheet(isPresented: $showAddBudget) {
            AddBudgetView { budget in
                viewModel.addBudget(budget)
            }
        }
        .sheet(isPresented: $showAddGoal) {
            AddGoalView { goal in
                viewModel.addGoal(goal)
            }
        }
    }
}

#Preview {
    HomeView(viewModel: FinanceViewModel())
}
