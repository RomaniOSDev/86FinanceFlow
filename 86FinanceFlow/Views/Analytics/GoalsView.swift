//
//  GoalsView.swift
//  86FinanceFlow
//

import SwiftUI

struct GoalsView: View {
    let goals: [Goal]
    var onAddGoal: () -> Void
    var onUpdateGoal: (Goal) -> Void

    @State private var selectedGoalForTopUp: Goal?
    @State private var selectedGoalForEdit: Goal?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                HStack {
                    Text("Goals")
                        .appSectionTitleStyle()
                    Spacer()
                    Button(action: onAddGoal) {
                        HStack(spacing: 4) {
                            Image(systemName: "plus.circle.fill")
                            Text("Add")
                        }
                        .font(.subheadline)
                        .foregroundColor(AppColors.incomeAccent)
                    }
                }

                if goals.isEmpty {
                    Text("No goals yet. Set savings goals to track progress.")
                        .foregroundColor(AppColors.expenseAccent.opacity(0.7))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 40)
                } else {
                    ForEach(goals) { goal in
                        GoalCardView(
                            goal: goal,
                            onAddContribution: { selectedGoalForTopUp = goal },
                            onEdit: { selectedGoalForEdit = goal }
                        )
                    }
                }
            }
            .padding(20)
        }
        .background(AppBackgroundView())
        .sheet(item: $selectedGoalForTopUp) { goal in
            AddGoalContributionView(goal: goal) { updated in
                onUpdateGoal(updated)
            }
        }
        .sheet(item: $selectedGoalForEdit) { goal in
            AddGoalView(existingGoal: goal) { updated in
                onUpdateGoal(updated)
            }
        }
    }
}

struct GoalCardView: View {
    let goal: Goal
    var onAddContribution: () -> Void
    var onEdit: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(goal.name)
                        .font(.headline)
                        .foregroundColor(AppColors.expenseAccent)
                    Text(goal.category.rawValue)
                        .font(.caption)
                        .foregroundColor(AppColors.expenseAccent.opacity(0.7))
                }
                Spacer()
                ZStack {
                    Circle()
                        .stroke(Color.gray.opacity(0.2), lineWidth: 6)
                        .frame(width: 56, height: 56)
                    Circle()
                        .trim(from: 0, to: CGFloat(goal.progressPercentage))
                        .stroke(AppColors.incomeAccent, style: StrokeStyle(lineWidth: 6, lineCap: .round))
                        .frame(width: 56, height: 56)
                        .rotationEffect(.degrees(-90))
                    Text("\(Int(goal.progressPercentage * 100))%")
                        .font(.caption2)
                        .fontWeight(.bold)
                        .foregroundColor(AppColors.expenseAccent)
                }
            }

            HStack {
                Text(currencyFormatter.string(from: NSNumber(value: goal.currentAmount)) ?? "0")
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundColor(AppColors.incomeAccent)
                Text("of")
                    .font(.caption)
                    .foregroundColor(AppColors.expenseAccent.opacity(0.6))
                Text(currencyFormatter.string(from: NSNumber(value: goal.targetAmount)) ?? "0")
                    .font(.subheadline)
                    .foregroundColor(AppColors.expenseAccent)
            }

            HStack {
                Spacer()
                Button(action: onEdit) {
                    Text("Edit")
                        .font(.caption)
                        .foregroundColor(AppColors.expenseAccent.opacity(0.8))
                }
                Button(action: onAddContribution) {
                    HStack(spacing: 4) {
                        Image(systemName: "plus.circle")
                        Text("Add contribution")
                    }
                    .font(.caption)
                    .foregroundColor(AppColors.incomeAccent)
                }
            }
            if let days = goal.daysRemaining, days > 0 {
                Text("\(days) days left")
                    .font(.caption)
                    .foregroundColor(AppColors.expenseAccent.opacity(0.7))
            }
        }
        .padding()
        .appCardStyle(cornerRadius: 16)
    }
}

#Preview {
    GoalsView(goals: [], onAddGoal: {}, onUpdateGoal: { _ in })
}
