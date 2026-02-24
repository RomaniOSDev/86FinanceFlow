//
//  DesignSystem.swift
//  86FinanceFlow
//
//  Shared styles for cards, sections and background.
//

import SwiftUI

struct AppBackgroundView: View {
    var body: some View {
        LinearGradient(
            colors: [
                AppColors.background,
                Color.white
            ],
            startPoint: .top,
            endPoint: .bottom
        )
        .ignoresSafeArea()
    }
}

extension View {
    /// Common card style: soft gradient, rounded corners, subtle shadow.
    func appCardStyle(cornerRadius: CGFloat = 16) -> some View {
        self
            .background(
                LinearGradient(
                    colors: [
                        Color.white,
                        Color.white.opacity(0.96)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .cornerRadius(cornerRadius)
            .shadow(color: Color.black.opacity(0.06), radius: 10, x: 0, y: 6)
    }

    /// Section header style for major titles.
    func appSectionTitleStyle() -> some View {
        self
            .font(.title3.weight(.semibold))
            .foregroundColor(AppColors.expenseAccent)
    }
}

