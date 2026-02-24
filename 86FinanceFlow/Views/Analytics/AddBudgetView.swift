//
//  AddBudgetView.swift
//  86FinanceFlow
//

import SwiftUI

struct AddBudgetView: View {
    @Environment(\.dismiss) private var dismiss

    private let existingBudget: Budget?

    @State private var amount: String
    @State private var period: Budget.BudgetPeriod

    var onSave: (Budget) -> Void

    init(existingBudget: Budget? = nil, onSave: @escaping (Budget) -> Void) {
        self.existingBudget = existingBudget
        self.onSave = onSave
        _amount = State(initialValue: existingBudget.map { String(Int($0.amount)) } ?? "")
        _period = State(initialValue: existingBudget?.period ?? .monthly)
    }

    private var isValid: Bool {
        Double(amount.replacingOccurrences(of: ",", with: ".")) ?? 0 > 0
    }

    var body: some View {
        NavigationView {
            ZStack {
                AppBackgroundView()

                VStack(spacing: 24) {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Total monthly budget")
                            .font(.subheadline)
                            .foregroundColor(AppColors.expenseAccent.opacity(0.8))

                        TextField("Amount", text: $amount)
                            .keyboardType(.decimalPad)
                            .padding()
                            .appCardStyle(cornerRadius: 16)
                            .foregroundColor(AppColors.expenseAccent)
                    }

                    VStack(alignment: .leading, spacing: 12) {
                        Text("Period")
                            .font(.subheadline)
                            .foregroundColor(AppColors.expenseAccent.opacity(0.8))

                        Picker("Period", selection: $period) {
                            ForEach(Budget.BudgetPeriod.allCases, id: \.self) { p in
                                Text(p.rawValue.capitalized)
                                    .tag(p)
                            }
                        }
                        .pickerStyle(.segmented)
                    }

                    Spacer()

                    Button(action: save) {
                        Text("Save budget")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(
                                LinearGradient(
                                    colors: [AppColors.incomeAccent, AppColors.expenseAccent],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .cornerRadius(18)
                            .shadow(color: AppColors.incomeAccent.opacity(0.35), radius: 10, y: 6)
                    }
                    .disabled(!isValid)
                    .opacity(isValid ? 1 : 0.6)
                }
                .padding(20)
            }
            .navigationTitle(existingBudget == nil ? "Add budget" : "Edit budget")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                    .foregroundColor(AppColors.incomeAccent)
                }
            }
        }
    }

    private func save() {
        guard let value = Double(amount.replacingOccurrences(of: ",", with: ".")), value > 0 else { return }
        let budget: Budget
        if let existing = existingBudget {
            budget = Budget(
                id: existing.id,
                categoryID: existing.categoryID,
                amount: value,
                period: period,
                startDate: existing.startDate,
                endDate: existing.endDate,
                notifications: existing.notifications
            )
        } else {
            budget = Budget(
                categoryID: nil,
                amount: value,
                period: period
            )
        }
        onSave(budget)
        dismiss()
    }
}

#Preview {
    AddBudgetView { _ in }
}

