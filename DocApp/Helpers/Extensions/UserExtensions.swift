//
//  UserExtensions.swift
//  DocApp
//
//  Created by Nikolay Borodin on 16/08/2026.
//

import Foundation

extension User {
    var seniorityText: String {
        yearsString(seniority)
    }
    
    var minPrice: Int? {
        [textChatPrice, videoChatPrice, homePrice, hospitalPrice]
            .filter { $0 > 0 }
            .min()
    }
    
    var minPriceText: String {
        guard let minPrice else { return "Цена не указана" }
        return "от \(minPrice) ₽"
    }
    
    var hasAvailableSlots: Bool {
        !freeReceptionTime.isEmpty || nearestReceptionTime != nil
    }
}

extension User: Hashable {
    static func == (lhs: User, rhs: User) -> Bool {
        lhs.id == rhs.id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}
