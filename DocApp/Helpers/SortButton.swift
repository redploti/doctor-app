//
//  SortButton.swift
//  DocApp
//
//  Created by Nikolay Borodin on 26/07/2026.
//

import SwiftUI

struct SortButton: View {
    let title: String
    let isSelected: Bool
    let isAscending: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 4) {
                Text(title)
                if isSelected {
                    Image(systemName: isAscending ? "arrow.up" : "arrow.down")
                        .font(.caption2)
                }
            }
            .font(.subheadline)
            .padding(.horizontal, 29)
            .padding(.vertical, 8)
            .background(isSelected ? Color.pink : Color.white)
            .foregroundStyle(isSelected ? .white : .gray)
            .clipShape(RoundedRectangle(cornerRadius: 10))
        }
    }
}

struct SortBar: View {
    @ObservedObject var vm: ContentViewModel
    
    var body: some View {
        HStack(spacing: 0) {
            SortButton(title: "По цене", isSelected: vm.sortOption == .price, isAscending: vm.isAscending) {
                vm.selectSort(.price)
            }
            SortButton(title: "По стажу", isSelected: vm.sortOption == .seniority, isAscending: vm.isAscending) {
                vm.selectSort(.seniority)
            }
            SortButton(title: "По рейтингу", isSelected: vm.sortOption == .rating, isAscending: vm.isAscending) {
                vm.selectSort(.rating)
            }
        }
    }
}
