//
//  AddGoalContributionView.swift
//  86FinanceFlow
//

import SwiftUI

struct AddGoalContributionView: View {
    @Environment(\.dismiss) private var dismiss

    let goal: Goal
    @State private var amount: String = ""

    var onSave: (Goal) -> Void

    private var isValid: Bool {
        (Double(amount.replacingOccurrences(of: ",", with: ".")) ?? 0) > 0
    }

    var body: some View {
        NavigationView {
            ZStack {
                AppBackgroundView()

                VStack(spacing: 20) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Add to goal")
                            .font(.headline)
                            .foregroundColor(AppColors.expenseAccent)
                        Text(goal.name)
                            .font(.subheadline)
                            .foregroundColor(AppColors.expenseAccent.opacity(0.7))
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)

                    VStack(alignment: .leading, spacing: 8) {
                        Text("Amount to add")
                            .font(.subheadline)
                            .foregroundColor(AppColors.expenseAccent.opacity(0.8))
                        TextField("0", text: $amount)
                            .keyboardType(.decimalPad)
                            .padding()
                            .appCardStyle(cornerRadius: 16)
                            .foregroundColor(AppColors.expenseAccent)
                    }

                    Spacer()

                    Button(action: save) {
                        Text("Save")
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
            .navigationTitle("Top up goal")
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
        guard let add = Double(amount.replacingOccurrences(of: ",", with: ".")), add > 0 else { return }
        var updated = goal
        updated.currentAmount += add
        onSave(updated)
        dismiss()
    }
}

#Preview {
    AddGoalContributionView(goal: Goal(name: "Vacation", targetAmount: 100000, category: .vacation), onSave: { _ in })
}

