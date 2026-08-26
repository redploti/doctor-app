//
//  ContentViewModel.swift
//  DocApp
//
//  Created by Nikolay Borodin on 24/06/2026.
//

import Foundation
import Combine

class ContentViewModel: ObservableObject {
    @Published var users: [User] = []
    
    private let manager = DataManager()
    
    @Published var searchText: String = ""
    @Published var sortOption: SortOption = .price
    @Published var isAscending: Bool = true
    @Published var favoriteIDs: Set<UUID> = []
    @Published var showFavoritesOnly: Bool = false
    
    private let favoritesKey = "favoriteDoctorIDs"
    
    init() {
        loadFavoritesFromStorage()
    }
    
    var filteredUsers: [User] {
        var result = users
        
        if showFavoritesOnly {
            result = result.filter { favoriteIDs.contains($0.id) }
        }
        
        if !searchText.isEmpty {
            result = result.filter {
                let fullName = "\($0.lastName) \($0.firstName) \($0.patronymic)"
                return fullName.localizedCaseInsensitiveContains(searchText)
            }
        }
        
        return result.sorted { lhs, rhs in
            let result: Bool
            switch sortOption {
            case .price:
                result = (lhs.minPrice ?? .max) < (rhs.minPrice ?? .max)
            case .seniority:
                result = lhs.seniority < rhs.seniority
            case .rating:
                result = lhs.ratingsRating < rhs.ratingsRating
            }
            return isAscending ? result : !result
        }
    }
    
    func selectSort(_ option: SortOption) {
        if sortOption == option {
            isAscending.toggle()
        } else {
            sortOption = option
            isAscending = true
        }
    }
    
    func isFavorite(_ user: User) -> Bool {
        favoriteIDs.contains(user.id)
    }
    
    func toggleFavorite(_ user: User) {
        if favoriteIDs.contains(user.id) {
            favoriteIDs.remove(user.id)
        } else {
            favoriteIDs.insert(user.id)
        }
        saveFavoritesToStorage()
    }
    
    private func loadFavoritesFromStorage() {
        guard let saved = UserDefaults.standard.array(forKey: favoritesKey) as? [String] else { return }
        favoriteIDs = Set(saved.compactMap(UUID.init))
    }
    
    private func saveFavoritesToStorage() {
        UserDefaults.standard.set(favoriteIDs.map(\.uuidString), forKey: favoritesKey)
    }
    
    func loadUsers() {
        users = manager.loadUsers()
    }
}

enum SortOption {
    case price
    case seniority
    case rating
}
