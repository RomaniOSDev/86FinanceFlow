//
//  ContentView.swift
//  86FinanceFlow
//
//  See your money. Control your flow.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = FinanceViewModel()
    @AppStorage("hasSeenOnboarding") private var hasSeenOnboarding = false

    var body: some View {
        TabView {
            HomeView(viewModel: viewModel)
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }

            AnalyticsTabView(viewModel: viewModel)
                .tabItem {
                    Label("Analytics", systemImage: "chart.bar.fill")
                }

            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape.fill")
                }
        }
        .tint(AppColors.incomeAccent)
        .onAppear {
            viewModel.loadAll()
        }
        .fullScreenCover(
            isPresented: Binding(
                get: { !hasSeenOnboarding },
                set: { if !$0 { hasSeenOnboarding = true } }
            )
        ) {
            OnboardingView(onComplete: {
                hasSeenOnboarding = true
            })
        }
    }
}

#Preview {
    ContentView()
}
