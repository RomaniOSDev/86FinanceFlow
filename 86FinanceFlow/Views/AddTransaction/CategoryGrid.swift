//
//  CategoryGrid.swift
//  86FinanceFlow
//

import SwiftUI

struct CategoryGrid: View {
    let categories: [Category]
    @Binding var selectedCategory: Category?

    private let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Category")
                .font(.subheadline)
                .foregroundColor(AppColors.expenseAccent.opacity(0.8))

            LazyVGrid(columns: columns, spacing: 12) {
                ForEach(categories) { category in
                    CategoryChip(
                        category: category,
                        isSelected: selectedCategory?.id == category.id
                    ) {
                        selectedCategory = category
                    }
                }
            }
        }
    }
}

struct CategoryChip: View {
    let category: Category
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 6) {
                Image(systemName: category.icon)
                    .font(.title3)
                    .foregroundColor(isSelected ? .white : category.color)
                Text(category.name)
                    .font(.caption2)
                    .lineLimit(1)
                    .foregroundColor(isSelected ? .white : AppColors.expenseAccent)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 12)
            .background(
                LinearGradient(
                    colors: isSelected
                        ? [category.color, category.color.opacity(0.8)]
                        : [category.color.opacity(0.12), category.color.opacity(0.06)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .cornerRadius(14)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    CategoryGrid(categories: DefaultCategories.expense, selectedCategory: .constant(nil))
        .padding()
}
