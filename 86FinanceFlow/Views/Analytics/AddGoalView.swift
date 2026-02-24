//
//  AddGoalView.swift
//  86FinanceFlow
//

import SwiftUI

struct AddGoalView: View {
    @Environment(\.dismiss) private var dismiss

    private let existingGoal: Goal?

    @State private var name: String
    @State private var targetAmount: String
    @State private var currentAmount: String
    @State private var category: Goal.GoalCategory
    @State private var priority: Goal.Priority
    @State private var hasDeadline: Bool
    @State private var deadline: Date

    var onSave: (Goal) -> Void

    init(existingGoal: Goal? = nil, onSave: @escaping (Goal) -> Void) {
        self.existingGoal = existingGoal
        self.onSave = onSave

        _name = State(initialValue: existingGoal?.name ?? "")
        _targetAmount = State(initialValue: existingGoal.map { String(Int($0.targetAmount)) } ?? "")
        _currentAmount = State(initialValue: existingGoal.map { String(Int($0.currentAmount)) } ?? "")
        _category = State(initialValue: existingGoal?.category ?? .emergencyFund)
        _priority = State(initialValue: existingGoal?.priority ?? .medium)
        _hasDeadline = State(initialValue: existingGoal?.deadline != nil)
        _deadline = State(initialValue: existingGoal?.deadline ?? (Calendar.current.date(byAdding: .month, value: 6, to: Date()) ?? Date()))
    }

    private var isValid: Bool {
        !name.trimmingCharacters(in: .whitespaces).isEmpty &&
        (Double(targetAmount.replacingOccurrences(of: ",", with: ".")) ?? 0) > 0
    }

    var body: some View {
        NavigationView {
            ZStack {
                AppBackgroundView()

                ScrollView {
                    VStack(spacing: 20) {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Goal name")
                                .font(.subheadline)
                                .foregroundColor(AppColors.expenseAccent.opacity(0.8))
                            TextField("New phone, vacation...", text: $name)
                                .padding()
                                .appCardStyle(cornerRadius: 16)
                                .foregroundColor(AppColors.expenseAccent)
                        }

                        VStack(alignment: .leading, spacing: 8) {
                            Text("Target amount")
                                .font(.subheadline)
                                .foregroundColor(AppColors.expenseAccent.opacity(0.8))
                            TextField("0", text: $targetAmount)
                                .keyboardType(.decimalPad)
                                .padding()
                                .appCardStyle(cornerRadius: 16)
                                .foregroundColor(AppColors.expenseAccent)
                        }

                        VStack(alignment: .leading, spacing: 8) {
                            Text("Already saved (optional)")
                                .font(.subheadline)
                                .foregroundColor(AppColors.expenseAccent.opacity(0.8))
                            TextField("0", text: $currentAmount)
                                .keyboardType(.decimalPad)
                                .padding()
                                .appCardStyle(cornerRadius: 16)
                                .foregroundColor(AppColors.expenseAccent)
                        }

                        VStack(alignment: .leading, spacing: 8) {
                            Text("Category")
                                .font(.subheadline)
                                .foregroundColor(AppColors.expenseAccent.opacity(0.8))
                            Picker("Category", selection: $category) {
                                ForEach(Goal.GoalCategory.allCases, id: \.self) { cat in
                                    Text(cat.rawValue)
                                        .tag(cat)
                                }
                            }
                            .pickerStyle(.menu)
                            .tint(AppColors.expenseAccent)
                        }

                        VStack(alignment: .leading, spacing: 8) {
                            Text("Priority")
                                .font(.subheadline)
                                .foregroundColor(AppColors.expenseAccent.opacity(0.8))
                            Picker("Priority", selection: $priority) {
                                ForEach(Goal.Priority.allCases, id: \.self) { p in
                                    Text(p.rawValue.capitalized)
                                        .tag(p)
                                }
                            }
                            .pickerStyle(.segmented)
                        }

                        Toggle(isOn: $hasDeadline) {
                            Text("Set deadline")
                                .foregroundColor(AppColors.expenseAccent)
                        }

                        if hasDeadline {
                            DatePicker("Deadline", selection: $deadline, displayedComponents: .date)
                                .datePickerStyle(.compact)
                                .tint(AppColors.expenseAccent)
                                .padding()
                                .appCardStyle(cornerRadius: 16)
                        }

                        Button(action: save) {
                            Text("Save goal")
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
            }
            .navigationTitle(existingGoal == nil ? "Add goal" : "Edit goal")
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
        guard let target = Double(targetAmount.replacingOccurrences(of: ",", with: ".")), target > 0 else { return }
        let current = Double(currentAmount.replacingOccurrences(of: ",", with: ".")) ?? 0

        let goal: Goal
        if let existing = existingGoal {
            goal = Goal(
                id: existing.id,
                name: name.trimmingCharacters(in: .whitespaces),
                targetAmount: target,
                currentAmount: current,
                deadline: hasDeadline ? deadline : nil,
                category: category,
                priority: priority
            )
        } else {
            goal = Goal(
                name: name.trimmingCharacters(in: .whitespaces),
                targetAmount: target,
                currentAmount: current,
                deadline: hasDeadline ? deadline : nil,
                category: category,
                priority: priority
            )
        }
        onSave(goal)
        dismiss()
    }
}

#Preview {
    AddGoalView { _ in }
}

