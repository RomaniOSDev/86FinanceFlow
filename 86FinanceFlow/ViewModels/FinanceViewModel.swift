//
//  FinanceViewModel.swift
//  86FinanceFlow
//

import Foundation
import SwiftUI
import Combine

@MainActor
final class FinanceViewModel: ObservableObject {
    @Published var transactions: [Transaction] = []
    @Published var budgets: [Budget] = []
    @Published var goals: [Goal] = []
    @Published var user: User = User()

    private let dataStore = FinanceDataStore.shared
    private let healthCalculator = FinanceHealthCalculator()

    var currentBalance: Double {
        transactions.reduce(0) { $0 + $1.signedAmount }
    }

    var monthlyFlow: Double {
        let calendar = Calendar.current
        let startOfMonth = calendar.date(from: calendar.dateComponents([.year, .month], from: Date())) ?? Date()
        return transactions
            .filter { $0.date >= startOfMonth }
            .reduce(0) { $0 + $1.signedAmount }
    }

    var recentTransactions: [Transaction] {
        Array(transactions.sorted { $0.date > $1.date }.prefix(5))
    }

    var financeHealthScore: Int {
        healthCalculator.calculateHealthScore(
            user: user,
            transactions: transactions,
            budgets: budgets,
            goals: goals
        )
    }

    var monthlyTransactions: [Transaction] {
        let calendar = Calendar.current
        let start = calendar.date(from: calendar.dateComponents([.year, .month], from: Date())) ?? Date()
        return transactions.filter { $0.date >= start }
    }

    var balanceHistory: [(Date, Double)] {
        var running: Double = 0
        return transactions
            .sorted { $0.date < $1.date }
            .map { t in
                running += t.signedAmount
                return (t.date, running)
            }
    }

    init() {
        loadAll()
    }

    func loadAll() {
        do {
            transactions = try dataStore.loadTransactions()
            budgets = try dataStore.loadBudgets()
            goals = try dataStore.loadGoals()
            user = try dataStore.loadUser()
        } catch {
            transactions = []
            budgets = []
            goals = []
            user = User()
        }
    }

    func addTransaction(_ transaction: Transaction) {
        transactions.insert(transaction, at: 0)
        saveTransactions()
    }

    func deleteTransaction(_ transaction: Transaction) {
        transactions.removeAll { $0.id == transaction.id }
        saveTransactions()
    }

    func addBudget(_ budget: Budget) {
        budgets.append(budget)
        saveBudgets()
    }

    func updateBudget(_ budget: Budget) {
        if let index = budgets.firstIndex(where: { $0.id == budget.id }) {
            budgets[index] = budget
            saveBudgets()
        }
    }

    func addGoal(_ goal: Goal) {
        goals.append(goal)
        saveGoals()
    }

    func updateGoal(_ goal: Goal) {
        if let i = goals.firstIndex(where: { $0.id == goal.id }) {
            goals[i] = goal
            saveGoals()
        }
    }

    private func saveTransactions() {
        try? dataStore.saveTransactions(transactions)
    }

    private func saveBudgets() {
        try? dataStore.saveBudgets(budgets)
    }

    private func saveGoals() {
        try? dataStore.saveGoals(goals)
    }
}
