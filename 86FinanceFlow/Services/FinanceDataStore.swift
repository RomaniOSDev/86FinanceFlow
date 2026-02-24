//
//  FinanceDataStore.swift
//  86FinanceFlow
//

import Foundation

final class FinanceDataStore {
    static let shared = FinanceDataStore()
    private let fileManager = FileManager.default
    private let documentsURL: URL

    private init() {
        documentsURL = fileManager.urls(for: .documentDirectory, in: .userDomainMask)[0]
    }

    // MARK: - Transactions
    func saveTransactions(_ transactions: [Transaction]) throws {
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        let data = try encoder.encode(transactions)
        let fileURL = documentsURL.appendingPathComponent("transactions.json")
        try data.write(to: fileURL)
    }

    func loadTransactions() throws -> [Transaction] {
        let fileURL = documentsURL.appendingPathComponent("transactions.json")
        guard fileManager.fileExists(atPath: fileURL.path) else { return [] }
        let data = try Data(contentsOf: fileURL)
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return try decoder.decode([Transaction].self, from: data)
    }

    // MARK: - Budgets
    func saveBudgets(_ budgets: [Budget]) throws {
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        let data = try encoder.encode(budgets)
        let fileURL = documentsURL.appendingPathComponent("budgets.json")
        try data.write(to: fileURL)
    }

    func loadBudgets() throws -> [Budget] {
        let fileURL = documentsURL.appendingPathComponent("budgets.json")
        guard fileManager.fileExists(atPath: fileURL.path) else { return [] }
        let data = try Data(contentsOf: fileURL)
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return try decoder.decode([Budget].self, from: data)
    }

    // MARK: - Goals
    func saveGoals(_ goals: [Goal]) throws {
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        let data = try encoder.encode(goals)
        let fileURL = documentsURL.appendingPathComponent("goals.json")
        try data.write(to: fileURL)
    }

    func loadGoals() throws -> [Goal] {
        let fileURL = documentsURL.appendingPathComponent("goals.json")
        guard fileManager.fileExists(atPath: fileURL.path) else { return [] }
        let data = try Data(contentsOf: fileURL)
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return try decoder.decode([Goal].self, from: data)
    }

    // MARK: - User
    func saveUser(_ user: User) throws {
        let encoder = JSONEncoder()
        let data = try encoder.encode(user)
        let fileURL = documentsURL.appendingPathComponent("user.json")
        try data.write(to: fileURL)
    }

    func loadUser() throws -> User {
        let fileURL = documentsURL.appendingPathComponent("user.json")
        guard fileManager.fileExists(atPath: fileURL.path) else { return User() }
        let data = try Data(contentsOf: fileURL)
        let decoder = JSONDecoder()
        return try decoder.decode(User.self, from: data)
    }
}
