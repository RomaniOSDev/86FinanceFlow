//
//  AddTransactionView.swift
//  86FinanceFlow
//

import SwiftUI

struct AddTransactionView: View {
    @Environment(\.dismiss) var dismiss
    @StateObject private var viewModel: AddTransactionViewModel
    @FocusState private var isAmountFocused: Bool
    @FocusState private var isCommentFocused: Bool
    var onSave: (Transaction) -> Void

    init(initialType: TransactionType = .expense, onSave: @escaping (Transaction) -> Void) {
        _viewModel = StateObject(wrappedValue: AddTransactionViewModel(initialType: initialType))
        self.onSave = onSave
    }

    var body: some View {
        NavigationView {
            ZStack {
                AppBackgroundView()

                ScrollView {
                    VStack(spacing: 24) {
                        HStack(spacing: 16) {
                            Button(action: { viewModel.transactionType = .income }) {
                                Text("Income")
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                                    .padding(.vertical, 12)
                                    .padding(.horizontal, 24)
                                    .background(viewModel.transactionType == .income ? AppColors.incomeAccent : Color.gray.opacity(0.2))
                                    .foregroundColor(viewModel.transactionType == .income ? .white : AppColors.expenseAccent)
                                    .cornerRadius(20)
                            }

                            Button(action: { viewModel.transactionType = .expense }) {
                                Text("Expense")
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                                    .padding(.vertical, 12)
                                    .padding(.horizontal, 24)
                                    .background(viewModel.transactionType == .expense ? AppColors.expenseAccent : Color.gray.opacity(0.2))
                                    .foregroundColor(viewModel.transactionType == .expense ? .white : AppColors.expenseAccent)
                                    .cornerRadius(20)
                            }
                        }
                        .onChange(of: viewModel.transactionType) { _, _ in
                            viewModel.category = nil
                        }

                        AmountInputView(amount: $viewModel.amount, isFocused: $isAmountFocused)

                        CategoryGrid(
                            categories: viewModel.categories(for: viewModel.transactionType),
                            selectedCategory: Binding(
                                get: { viewModel.category },
                                set: { viewModel.category = $0 }
                            )
                        )

                        VStack(alignment: .leading, spacing: 12) {
                            Text("Date")
                                .font(.subheadline)
                                .foregroundColor(AppColors.expenseAccent.opacity(0.8))
                            DatePicker("", selection: $viewModel.date, displayedComponents: .date)
                                .labelsHidden()
                                .tint(AppColors.expenseAccent)
                        }
                        .padding()
                        .appCardStyle(cornerRadius: 16)

                        TextField("Comment (optional)", text: $viewModel.comment)
                            .padding()
                            .appCardStyle(cornerRadius: 16)
                            .foregroundColor(AppColors.expenseAccent)
                            .focused($isCommentFocused)

                        Button(action: saveAndDismiss) {
                            Text("Save")
                                .font(.headline)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(AppColors.incomeAccent)
                                .cornerRadius(15)
                        }
                        .disabled(!viewModel.isValid)
                        .opacity(viewModel.isValid ? 1 : 0.6)

                        Spacer(minLength: 40)
                    }
                    .padding(20)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .contentShape(Rectangle())
                    .onTapGesture {
                        isAmountFocused = false
                        isCommentFocused = false
                    }
                }
                .scrollDismissesKeyboard(.interactively)
            }
            .navigationTitle("Add transaction")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                    .foregroundColor(AppColors.incomeAccent)
                }
            }
        }
    }

    private func saveAndDismiss() {
        if let transaction = viewModel.saveTransaction() {
            onSave(transaction)
            viewModel.reset()
            dismiss()
        }
    }
}

#Preview {
    AddTransactionView(onSave: { _ in })
}
