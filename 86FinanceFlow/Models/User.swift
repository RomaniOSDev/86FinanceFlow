//
//  User.swift
//  86FinanceFlow
//

import Foundation

struct User: Codable {
    var totalDebt: Double
    var annualIncome: Double
    var averageDebtInterestRate: Double

    init(totalDebt: Double = 0, annualIncome: Double = 0, averageDebtInterestRate: Double = 0) {
        self.totalDebt = totalDebt
        self.annualIncome = annualIncome
        self.averageDebtInterestRate = averageDebtInterestRate
    }
}
