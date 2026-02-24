//
//  SettingsView.swift
//  86FinanceFlow
//

import SwiftUI
import StoreKit

struct SettingsView: View {
    var body: some View {
        NavigationView {
            ZStack {
                AppBackgroundView()

                ScrollView {
                    VStack(spacing: 0) {
                        SettingsSection(title: "Support") {
                            SettingsRow(
                                icon: "star.fill",
                                title: "Rate us",
                                color: AppColors.incomeAccent
                            ) {
                                rateApp()
                            }
                        }

                        SettingsSection(title: "Legal") {
                            SettingsRow(
                                icon: "hand.raised.fill",
                                title: "Privacy Policy",
                                color: AppColors.expenseAccent
                            ) {
                                openURL("https://www.termsfeed.com/live/0de9d212-cc12-4003-b950-6c6e8c54392f")
                            }

                            SettingsRow(
                                icon: "doc.text.fill",
                                title: "Terms of Use",
                                color: AppColors.expenseAccent
                            ) {
                                openURL("https://www.termsfeed.com/live/5d700b7e-c200-412e-b804-28ccd4b53611")
                            }
                        }
                    }
                    .padding(20)
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.large)
        }
    }

    private func openURL(_ urlString: String) {
        if let url = URL(string: urlString) {
            UIApplication.shared.open(url)
        }
    }

    private func rateApp() {
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
            SKStoreReviewController.requestReview(in: windowScene)
        }
    }
}

private struct SettingsSection<Content: View>: View {
    let title: String
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundColor(AppColors.expenseAccent.opacity(0.8))
                .padding(.horizontal, 4)

            VStack(spacing: 0) {
                content
            }
            .appCardStyle(cornerRadius: 16)
        }
        .padding(.bottom, 24)
    }
}

private struct SettingsRow: View {
    let icon: String
    let title: String
    let color: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 14) {
                Image(systemName: icon)
                    .font(.body)
                    .foregroundColor(color)
                    .frame(width: 28, alignment: .center)

                Text(title)
                    .font(.body)
                    .foregroundColor(AppColors.expenseAccent)

                Spacer()

                Image(systemName: "chevron.right")
                    .font(.caption.weight(.semibold))
                    .foregroundColor(AppColors.expenseAccent.opacity(0.5))
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    SettingsView()
}
