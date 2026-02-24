//
//  BalanceHeaderView.swift
//  86FinanceFlow
//

import SwiftUI

struct BalanceHeaderView: View {
    let balance: Double
    let monthlyFlow: Double

    var body: some View {
        VStack(spacing: 10) {
            Text("Current balance")
                .font(.caption)
                .foregroundColor(AppColors.expenseAccent.opacity(0.7))

            Text(currencyFormatter.string(from: NSNumber(value: balance)) ?? "0 ₽")
                .font(.system(size: 42, weight: .bold, design: .rounded))
                .foregroundColor(balance >= 0 ? AppColors.incomeAccent : .red)

            HStack(spacing: 4) {
                Image(systemName: monthlyFlow >= 0 ? "arrow.up.right" : "arrow.down.right")
                Text("This month: \(currencyFormatter.string(from: NSNumber(value: monthlyFlow)) ?? "0 ₽")")
            }
            .font(.subheadline)
            .foregroundColor(monthlyFlow >= 0 ? AppColors.incomeAccent : .red)
        }
        .padding(.top, 32)
        .padding(.bottom, 24)
        .padding(.horizontal, 20)
        .frame(maxWidth: .infinity)
        .background(
            LinearGradient(
                colors: [
                    Color.white,
                    AppColors.background
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .cornerRadius(28)
        .shadow(color: .black.opacity(0.08), radius: 16, y: 8)
    }
}

#Preview {
    BalanceHeaderView(balance: 45280, monthlyFlow: 12450)
}
