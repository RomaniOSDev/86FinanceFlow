//
//  BalanceTrendView.swift
//  86FinanceFlow
//

import SwiftUI

enum BalanceTrendPeriod: String, CaseIterable, Identifiable {
    case month
    case threeMonths
    case year
    case all

    var id: String { rawValue }

    var title: String {
        switch self {
        case .month: return "1M"
        case .threeMonths: return "3M"
        case .year: return "1Y"
        case .all: return "All"
        }
    }
}

struct BalanceTrendView: View {
    let transactions: [Transaction]

    @State private var selectedPeriod: BalanceTrendPeriod = .month

    private var filteredHistory: [(Date, Double)] {
        guard !transactions.isEmpty else { return [] }

        let now = Date()
        let calendar = Calendar.current
        let startDate: Date

        switch selectedPeriod {
        case .month:
            startDate = calendar.date(byAdding: .month, value: -1, to: now) ?? now
        case .threeMonths:
            startDate = calendar.date(byAdding: .month, value: -3, to: now) ?? now
        case .year:
            startDate = calendar.date(byAdding: .year, value: -1, to: now) ?? now
        case .all:
            startDate = Date.distantPast
        }

        let filtered = transactions
            .filter { $0.date >= startDate }
            .sorted { $0.date < $1.date }

        var running: Double = 0
        return filtered.map { t in
            running += t.signedAmount
            return (t.date, running)
        }
    }

    private var points: [(CGFloat, CGFloat)] {
        guard filteredHistory.count > 1 else { return [] }
        let values = filteredHistory.map { $0.1 }
        let minVal = (values.min() ?? 0) - 1
        let maxVal = (values.max() ?? 1) + 1
        let range = maxVal - minVal
        guard range > 0 else { return [] }
        return filteredHistory.enumerated().map { i, _ in
            let x = CGFloat(i) / max(1, CGFloat(filteredHistory.count - 1))
            let y = 1 - CGFloat((values[i] - minVal) / range)
            return (x, y)
        }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("Balance trend")
                    .appSectionTitleStyle()

                Picker("Period", selection: $selectedPeriod) {
                    ForEach(BalanceTrendPeriod.allCases) { period in
                        Text(period.title)
                            .tag(period)
                    }
                }
                .pickerStyle(.segmented)

                if filteredHistory.isEmpty {
                    Text("Add transactions to see the trend")
                        .foregroundColor(AppColors.expenseAccent.opacity(0.7))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 60)
                } else {
                    VStack(alignment: .leading, spacing: 8) {
                        if let last = filteredHistory.last {
                            Text(currencyFormatter.string(from: NSNumber(value: last.1)) ?? "0")
                                .font(.title)
                                .fontWeight(.bold)
                                .foregroundColor(last.1 >= 0 ? AppColors.incomeAccent : .red)
                        }
                        Text("Cumulative balance over time")
                            .font(.caption)
                            .foregroundColor(AppColors.expenseAccent.opacity(0.7))
                    }

                    if points.count >= 2 {
                        GeometryReader { geo in
                            ZStack(alignment: .bottomLeading) {
                                Path { path in
                                    path.move(to: CGPoint(x: points[0].0 * geo.size.width, y: points[0].1 * geo.size.height))
                                    for i in 1..<points.count {
                                        path.addLine(to: CGPoint(x: points[i].0 * geo.size.width, y: points[i].1 * geo.size.height))
                                    }
                                }
                                .stroke(
                                    LinearGradient(
                                        colors: [AppColors.incomeAccent, AppColors.expenseAccent],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    ),
                                    style: StrokeStyle(lineWidth: 3, lineCap: .round, lineJoin: .round)
                                )
                            }
                        }
                        .frame(height: 200)
                        .appCardStyle(cornerRadius: 16)
                    }
                }
            }
            .padding(20)
        }
        .background(AppBackgroundView())
    }
}

#Preview {
    BalanceTrendView(transactions: [])
}
