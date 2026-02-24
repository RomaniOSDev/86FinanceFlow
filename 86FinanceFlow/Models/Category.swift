//
//  Category.swift
//  86FinanceFlow
//

import Foundation
import SwiftUI

struct Category: Identifiable, Codable, Equatable, Hashable {
    let id: UUID
    let name: String
    let icon: String
    let colorHex: String
    let parentCategoryID: UUID?
    let isSystem: Bool
    let isIncome: Bool

    init(
        id: UUID = UUID(),
        name: String,
        icon: String,
        colorHex: String,
        parentCategoryID: UUID? = nil,
        isSystem: Bool = false,
        isIncome: Bool = false
    ) {
        self.id = id
        self.name = name
        self.icon = icon
        self.colorHex = colorHex
        self.parentCategoryID = parentCategoryID
        self.isSystem = isSystem
        self.isIncome = isIncome
    }

    var color: Color {
        Color(hex: colorHex)
    }
}

// Default categories
enum DefaultCategories {
    static let income: [Category] = [
        Category(name: "Salary", icon: "banknote", colorHex: "4A91D6", isSystem: true, isIncome: true),
        Category(name: "Freelance", icon: "laptopcomputer", colorHex: "4A91D6", isSystem: true, isIncome: true),
        Category(name: "Investments", icon: "chart.line.uptrend.xyaxis", colorHex: "4A91D6", isSystem: true, isIncome: true),
        Category(name: "Gifts", icon: "gift", colorHex: "4A91D6", isSystem: true, isIncome: true),
        Category(name: "Refunds", icon: "arrow.uturn.backward", colorHex: "4A91D6", isSystem: true, isIncome: true)
    ]

    static let expense: [Category] = [
        Category(name: "Housing", icon: "house", colorHex: "153254", isSystem: true, isIncome: false),
        Category(name: "Transport", icon: "car", colorHex: "1e4976", isSystem: true, isIncome: false),
        Category(name: "Groceries", icon: "cart", colorHex: "153254", isSystem: true, isIncome: false),
        Category(name: "Cafe & Restaurants", icon: "fork.knife", colorHex: "1a3d5c", isSystem: true, isIncome: false),
        Category(name: "Clothing & Beauty", icon: "tshirt", colorHex: "153254", isSystem: true, isIncome: false),
        Category(name: "Health", icon: "heart", colorHex: "1e4976", isSystem: true, isIncome: false),
        Category(name: "Entertainment", icon: "gamecontroller", colorHex: "153254", isSystem: true, isIncome: false),
        Category(name: "Education", icon: "book", colorHex: "1a3d5c", isSystem: true, isIncome: false),
        Category(name: "Gifts & Donations", icon: "gift", colorHex: "153254", isSystem: true, isIncome: false),
        Category(name: "Subscriptions", icon: "creditcard", colorHex: "1e4976", isSystem: true, isIncome: false),
        Category(name: "Other", icon: "ellipsis.circle", colorHex: "153254", isSystem: true, isIncome: false)
    ]

    static var all: [Category] {
        income + expense
    }
}
