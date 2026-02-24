//
//  Goal.swift
//  86FinanceFlow
//

import Foundation

struct Goal: Identifiable, Codable {
    let id: UUID
    var name: String
    var targetAmount: Double
    var currentAmount: Double
    var deadline: Date?
    var category: GoalCategory
    var priority: Priority

    enum GoalCategory: String, Codable, CaseIterable {
        case emergencyFund = "Emergency fund"
        case vacation = "Vacation"
        case electronics = "Electronics"
        case education = "Education"
        case home = "Home"
        case car = "Car"
        case wedding = "Wedding"
        case investment = "Investments"
        case other = "Other"
    }

    enum Priority: String, Codable, CaseIterable {
        case low
        case medium
        case high
        case critical
    }

    init(
        id: UUID = UUID(),
        name: String,
        targetAmount: Double,
        currentAmount: Double = 0,
        deadline: Date? = nil,
        category: GoalCategory,
        priority: Priority = .medium
    ) {
        self.id = id
        self.name = name
        self.targetAmount = targetAmount
        self.currentAmount = currentAmount
        self.deadline = deadline
        self.category = category
        self.priority = priority
    }

    var progressPercentage: Double {
        guard targetAmount > 0 else { return 0 }
        return min(1.0, currentAmount / targetAmount)
    }

    var daysRemaining: Int? {
        guard let deadline = deadline else { return nil }
        return Calendar.current.dateComponents([.day], from: Date(), to: deadline).day
    }

    var requiredMonthlySaving: Double? {
        guard let days = daysRemaining, days > 0 else { return nil }
        let remainingAmount = targetAmount - currentAmount
        let monthsRemaining = Double(days) / 30.44
        return remainingAmount / max(1, monthsRemaining)
    }
}
