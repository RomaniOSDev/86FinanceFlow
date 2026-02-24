//
//  OnboardingView.swift
//  86FinanceFlow
//

import SwiftUI

private enum OnboardingPage: Int, CaseIterable {
    case welcome
    case track
    case control

    var title: String {
        switch self {
        case .welcome: return "Welcome to Finance Flow"
        case .track: return "Track every flow"
        case .control: return "Control your money"
        }
    }

    var subtitle: String {
        switch self {
        case .welcome: return "See your money. Control your flow."
        case .track: return "Add income and expenses in seconds. Categories and budgets at a glance."
        case .control: return "Set goals, follow budgets, and watch your finance health grow."
        }
    }

    var icon: String {
        switch self {
        case .welcome: return "chart.line.uptrend.xyaxis"
        case .track: return "arrow.left.arrow.right"
        case .control: return "heart.fill"
        }
    }
}

struct OnboardingView: View {
    var onComplete: () -> Void

    @State private var currentPage: Int = 0

    private var isLastPage: Bool {
        currentPage == OnboardingPage.allCases.count - 1
    }

    var body: some View {
        ZStack {
            AppBackgroundView()

            VStack(spacing: 0) {
                TabView(selection: $currentPage) {
                    ForEach(OnboardingPage.allCases, id: \.rawValue) { page in
                        OnboardingPageView(
                            title: page.title,
                            subtitle: page.subtitle,
                            icon: page.icon
                        )
                        .tag(page.rawValue)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .never))

                PageControl(numberOfPages: OnboardingPage.allCases.count, currentPage: currentPage)
                    .padding(.top, 8)

                Button(action: {
                    if isLastPage {
                        completeOnboarding()
                    } else {
                        withAnimation {
                            currentPage += 1
                        }
                    }
                }) {
                    Text(isLastPage ? "Get Started" : "Next")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(
                            LinearGradient(
                                colors: [AppColors.incomeAccent, AppColors.expenseAccent],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(16)
                }
                .padding(.horizontal, 24)
                .padding(.top, 32)
                .padding(.bottom, 50)
            }
        }
    }

    private func completeOnboarding() {
        UserDefaults.standard.set(true, forKey: "hasSeenOnboarding")
        onComplete()
    }
}

private struct OnboardingPageView: View {
    let title: String
    let subtitle: String
    let icon: String

    var body: some View {
        VStack(spacing: 32) {
            Spacer()

            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [
                                AppColors.incomeAccent.opacity(0.2),
                                AppColors.expenseAccent.opacity(0.15)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 160, height: 160)

                Image(systemName: icon)
                    .font(.system(size: 64))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [AppColors.incomeAccent, AppColors.expenseAccent],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            }

            VStack(spacing: 12) {
                Text(title)
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(AppColors.expenseAccent)
                    .multilineTextAlignment(.center)

                Text(subtitle)
                    .font(.body)
                    .foregroundColor(AppColors.expenseAccent.opacity(0.8))
                    .multilineTextAlignment(.center)
                    .lineSpacing(4)
            }
            .padding(.horizontal, 32)

            Spacer()
            Spacer()
        }
    }
}

private struct PageControl: View {
    let numberOfPages: Int
    let currentPage: Int

    var body: some View {
        HStack(spacing: 8) {
            ForEach(0..<numberOfPages, id: \.self) { index in
                Circle()
                    .fill(index == currentPage ? AppColors.incomeAccent : AppColors.expenseAccent.opacity(0.3))
                    .frame(width: index == currentPage ? 10 : 8, height: index == currentPage ? 10 : 8)
            }
        }
    }
}

#Preview {
    OnboardingView(onComplete: {})
}
