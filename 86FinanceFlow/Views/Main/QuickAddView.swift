//
//  QuickAddView.swift
//  86FinanceFlow
//

import SwiftUI

struct QuickAddView: View {
    var onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 8) {
                Image(systemName: "plus.circle.fill")
                    .font(.system(size: 56))
                    .foregroundColor(AppColors.incomeAccent)
                Text("Tap to add transaction")
                    .font(.subheadline)
                    .foregroundColor(AppColors.expenseAccent.opacity(0.8))
                Text("Or swipe down for quick input")
                    .font(.caption)
                    .foregroundColor(AppColors.expenseAccent.opacity(0.5))
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 24)
            .appCardStyle(cornerRadius: 20)
            .padding(.horizontal, 20)
        }
        .buttonStyle(.plain)
    }
}

struct AddButton: View {
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: "plus")
                .font(.system(size: 24, weight: .semibold))
                .foregroundColor(.white)
                .frame(width: 60, height: 60)
                .background(AppColors.incomeAccent)
                .clipShape(Circle())
                .shadow(color: AppColors.incomeAccent.opacity(0.4), radius: 8, y: 4)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    QuickAddView(onTap: {})
}
