//
//  FinanceHealthView.swift
//  86FinanceFlow
//

import SwiftUI

struct FinanceHealthView: View {
    let score: Int

    private var healthColor: Color {
        switch score {
        case 80...100: return .green
        case 60..<80: return AppColors.incomeAccent
        case 40..<60: return .orange
        default: return .red
        }
    }

    private var healthStatus: String {
        switch score {
        case 80...100: return "Excellent"
        case 60..<80: return "Good"
        case 40..<60: return "Average"
        case 20..<40: return "Needs attention"
        default: return "Critical"
        }
    }

    var body: some View {
        VStack(spacing: 16) {
            Text("Finance Health")
                .font(.caption)
                .foregroundColor(AppColors.expenseAccent.opacity(0.7))

            ZStack {
                Circle()
                    .stroke(
                        LinearGradient(
                            colors: [
                                AppColors.expenseAccent.opacity(0.1),
                                AppColors.incomeAccent.opacity(0.15)
                            ],
                            startPoint: .top,
                            endPoint: .bottom
                        ),
                        lineWidth: 10
                    )
                    .frame(width: 120, height: 120)

                Circle()
                    .trim(from: 0, to: CGFloat(min(score, 100)) / 100)
                    .stroke(
                        LinearGradient(
                            colors: [
                                AppColors.incomeAccent,
                                healthColor
                            ],
                            startPoint: .leading,
                            endPoint: .trailing
                        ),
                        style: StrokeStyle(lineWidth: 10, lineCap: .round)
                    )
                    .frame(width: 120, height: 120)
                    .rotationEffect(.degrees(-90))
                    .animation(.easeOut(duration: 0.8), value: score)

                VStack(spacing: 2) {
                    Text("\(score)%")
                        .font(.system(size: 24, weight: .bold, design: .rounded))
                        .foregroundColor(AppColors.expenseAccent)
                    Text(healthStatus)
                        .font(.caption2)
                        .foregroundColor(healthColor)
                }
            }
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 16)
        .appCardStyle(cornerRadius: 20)
    }
}

#Preview {
    FinanceHealthView(score: 72)
}
