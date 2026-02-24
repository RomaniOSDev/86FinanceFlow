//
//  AmountInputView.swift
//  86FinanceFlow
//

import SwiftUI

struct AmountInputView: View {
    @Binding var amount: String
    var isFocused: FocusState<Bool>.Binding

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Amount")
                .font(.subheadline)
                .foregroundColor(AppColors.expenseAccent.opacity(0.8))

            TextField("0", text: $amount)
                .keyboardType(.decimalPad)
                .font(.system(size: 32, weight: .bold, design: .rounded))
                .foregroundColor(AppColors.expenseAccent)
                .padding()
                .appCardStyle(cornerRadius: 16)
                .focused(isFocused)
        }
    }
}

private struct AmountInputViewPreviewWrapper: View {
    @State private var amount: String = "1234"
    @FocusState private var isFocused: Bool

    var body: some View {
        AmountInputView(amount: $amount, isFocused: $isFocused)
            .padding()
            .background(AppColors.background)
    }
}

#Preview {
    AmountInputViewPreviewWrapper()
}
