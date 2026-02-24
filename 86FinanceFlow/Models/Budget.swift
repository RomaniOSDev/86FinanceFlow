//
//  Budget.swift
//  86FinanceFlow
//

import Foundation

struct Budget: Identifiable, Codable {
    let id: UUID
    var categoryID: UUID?
    var amount: Double
    var period: BudgetPeriod
    var startDate: Date
    var endDate: Date?
    var notifications: [BudgetNotificationLevel]

    enum BudgetPeriod: String, Codable, CaseIterable {
        case daily
        case weekly
        case monthly
        case quarterly
        case yearly
    }

    enum BudgetNotificationLevel: Double, Codable {
        case warning = 0.8
        case critical = 0.95
        case exceeded = 1.0
    }

    init(
        id: UUID = UUID(),
        categoryID: UUID? = nil,
        amount: Double,
        period: BudgetPeriod,
        startDate: Date = Date(),
        endDate: Date? = nil,
        notifications: [BudgetNotificationLevel] = [.warning, .critical, .exceeded]
    ) {
        self.id = id
        self.categoryID = categoryID
        self.amount = amount
        self.period = period
        self.startDate = startDate
        self.endDate = endDate
        self.notifications = notifications
    }

    func currentSpending(transactions: [Transaction]) -> Double {
        let now = Date()
        let calendar = Calendar.current
        let rangeStart: Date
        let rangeEnd: Date

        switch period {
        case .daily:
            rangeStart = calendar.startOfDay(for: now)
            rangeEnd = now
        case .weekly:
            rangeStart = calendar.date(from: calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: now)) ?? now
            rangeEnd = now
        case .monthly:
            rangeStart = calendar.date(from: calendar.dateComponents([.year, .month], from: now)) ?? now
            rangeEnd = now
        case .quarterly:
            let month = calendar.component(.month, from: now)
            let quarterStartMonth = ((month - 1) / 3) * 3 + 1
            rangeStart = calendar.date(from: DateComponents(year: calendar.component(.year, from: now), month: quarterStartMonth, day: 1)) ?? now
            rangeEnd = now
        case .yearly:
            rangeStart = calendar.date(from: calendar.dateComponents([.year], from: now)) ?? now
            rangeEnd = now
        }

        return transactions.filter { transaction in
            guard transaction.date >= rangeStart, transaction.date <= rangeEnd else { return false }
            if let categoryID = categoryID {
                return transaction.category.id == categoryID && transaction.type == .expense
            }
            return transaction.type == .expense
        }.reduce(0) { $0 + $1.amount }
    }

    func remainingAmount(transactions: [Transaction]) -> Double {
        max(0, amount - currentSpending(transactions: transactions))
    }

    func utilizationPercentage(transactions: [Transaction]) -> Double {
        guard amount > 0 else { return 0 }
        return min(1.0, currentSpending(transactions: transactions) / amount)
    }
}
