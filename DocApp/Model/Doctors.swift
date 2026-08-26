//
//  Doctors.swift
//  DocApp
//
//  Created by Nikolay Borodin on 24/06/2026.
//

import Foundation

struct Response: Decodable {
    let record: Record
}

struct Record: Decodable {
    let count: Int
    let previous: String?
    let message: String
    let errors: String?
    let data: UsersData
}

struct UsersData: Decodable {
    let users: [User]
}

struct User: Decodable, Identifiable {
    let id: UUID
    let slug: String
    let firstName: String
    let patronymic: String
    let lastName: String
    let gender: String
    let genderLabel: String
    let specialization: [Specialization]
    let ratings: [Rating]
    let ratingsRating: Double
    let seniority: Int
    let textChatPrice: Int
    let videoChatPrice: Int
    let homePrice: Int
    let hospitalPrice: Int
    let avatar: String?
    let nearestReceptionTime: Int?
    let freeReceptionTime: [ReceptionTime]
    let educationTypeLabel: EducationTypeLabel?
    let higherEducation: [Education]
    let workExpirience: [WorkExpirience]
    let advancedTraining: [WorkExpirience]
    let rank: Int
    let rankLabel: String
    let scientificDegree: Int
    let scientificDegreeLabel: String
    let category: Int
    let categoryLabel: String
    let isFavorite: Bool
    
    func yearsString(_ count: Int) -> String {
        let remainder100 = count % 100
        let remainder10 = count % 10
        
        if remainder100 >= 11 && remainder100 <= 14 {
            return "\(count) лет"
        }
        
        switch remainder10 {
        case 1:
            return "\(count) год"
        case 2,3,4:
            return "\(count) года"
        default:
            return "\(count) лет"
        }
    }
}

struct Specialization: Decodable {
    let id: Int
    let name: String
    let isModerated: Bool
}

struct Rating: Decodable {
    let id: Int
    let name: String
    let value: Double
}

struct Education: Decodable {
    let id: Int
    let university: String
    let specialization: String
    let qualification: String
    let startDate: Int
    let endDate: Int
    let untilNow: Bool
    let isModerated: Bool
}

struct ReceptionTime: Decodable {
    let time: Int
}

struct EducationTypeLabel: Decodable {
    let id: Int
    let name: String
}

struct WorkExpirience: Decodable {
    let id: Int
    let organization: String
    let position: String
}
