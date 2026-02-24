//
//  Transaction.swift
//  86FinanceFlow
//

import Foundation

enum TransactionType: String, Codable, CaseIterable {
    case income
    case expense
    case transfer
}

struct RecurrencePattern: Codable, Equatable {
    let frequency: String // daily, weekly, monthly
    let interval: Int
}

struct Transaction: Identifiable, Codable, Equatable {
    let id: UUID
    var type: TransactionType
    var amount: Double
    var currency: String
    var category: Category
    var date: Date
    var comment: String?
    var location: String?
    var tags: [String]
    var isRecurring: Bool
    var recurrencePattern: RecurrencePattern?
    var receiptImage: Data?

    init(
        id: UUID = UUID(),
        type: TransactionType,
        amount: Double,
        currency: String = "RUB",
        category: Category,
        date: Date = Date(),
        comment: String? = nil,
        location: String? = nil,
        tags: [String] = [],
        isRecurring: Bool = false,
        recurrencePattern: RecurrencePattern? = nil,
        receiptImage: Data? = nil
    ) {
        self.id = id
        self.type = type
        self.amount = amount
        self.currency = currency
        self.category = category
        self.date = date
        self.comment = comment
        self.location = location
        self.tags = tags
        self.isRecurring = isRecurring
        self.recurrencePattern = recurrencePattern
        self.receiptImage = receiptImage
    }

    var signedAmount: Double {
        switch type {
        case .income: return amount
        case .expense: return -amount
        case .transfer: return 0
        }
    }
}
