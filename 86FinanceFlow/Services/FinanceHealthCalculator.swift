//
//  FinanceHealthCalculator.swift
//  86FinanceFlow
//

import Foundation

final class FinanceHealthCalculator {
    func calculateHealthScore(
        user: User,
        transactions: [Transaction],
        budgets: [Budget],
        goals: [Goal]
    ) -> Int {
        let components = [
            savingsScore(goals: goals),
            spendingControlScore(transactions: transactions, budgets: budgets),
            debtScore(user: user),
            diversificationScore(user: user),
            planningScore(user: user, transactions: transactions)
        ]
        let weights: [Double] = [0.3, 0.25, 0.2, 0.15, 0.1]
        var totalScore = 0.0
        for (component, weight) in zip(components, weights) {
            totalScore += component * weight
        }
        return Int(round(min(100, max(0, totalScore))))
    }

    private func savingsScore(goals: [Goal]) -> Double {
        guard !goals.isEmpty else { return 50 }
        let totalProgress = goals.reduce(0.0) { $0 + $1.progressPercentage }
        let averageProgress = totalProgress / Double(goals.count)
        return min(100, averageProgress * 100)
    }

    private func spendingControlScore(transactions: [Transaction], budgets: [Budget]) -> Double {
        guard !budgets.isEmpty else { return 50 }
        let expenseTransactions = transactions.filter { $0.type == .expense }
        guard !expenseTransactions.isEmpty else { return 80 }

        let budgetUtilization = budgets.map { $0.utilizationPercentage(transactions: transactions) }
        let averageUtilization = budgetUtilization.reduce(0, +) / Double(budgetUtilization.count)

        let budgetScore: Double
        if averageUtilization <= 0.8 {
            budgetScore = 100 * (1 - abs(averageUtilization - 0.75) / 0.75)
        } else {
            budgetScore = max(0, 100 * (1 - (averageUtilization - 0.8) * 5))
        }

        let plannedCount = Double(transactions.filter { $0.tags.contains("Plan") }.count)
        let totalCount = Double(expenseTransactions.count)
        let impulseRatio = totalCount > 0 ? 1 - (plannedCount / totalCount) : 0.5
        let impulseScore = max(0, 100 * (1 - impulseRatio * 2))

        return min(100, (budgetScore * 0.7 + impulseScore * 0.3))
    }

    private func debtScore(user: User) -> Double {
        guard user.totalDebt > 0 else { return 100 }
        let annualIncome = max(user.annualIncome, 1)
        let debtToIncomeRatio = user.totalDebt / annualIncome

        let score: Double
        switch debtToIncomeRatio {
        case ..<0.1: score = 100
        case 0.1..<0.3: score = 80
        case 0.3..<0.5: score = 60
        case 0.5..<0.8: score = 40
        default: score = 20
        }
        let interestPenalty = min(30, user.averageDebtInterestRate * 2)
        return max(0, score - interestPenalty)
    }

    private func diversificationScore(user: User) -> Double {
        if user.annualIncome > 0 { return 70 }
        return 50
    }

    private func planningScore(user: User, transactions: [Transaction]) -> Double {
        let lastMonth = Calendar.current.date(byAdding: .month, value: -1, to: Date()) ?? Date()
        let recentCount = transactions.filter { $0.date >= lastMonth }.count
        if recentCount >= 10 { return 90 }
        if recentCount >= 5 { return 70 }
        if recentCount >= 1 { return 50 }
        return 30
    }
}
