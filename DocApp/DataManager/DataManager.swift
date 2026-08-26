//
//  DataManager.swift
//  DocApp
//
//  Created by Nikolay Borodin on 04/07/2026.
//

import Foundation

class DataManager {
    
    func loadUsers() -> [User] {
        guard let url = Bundle.main.url(forResource: "doctors", withExtension: "json") else {
            return []
        }
        
        do {
            let data = try Data(contentsOf: url)
            
            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .convertFromSnakeCase
            
            let response = try decoder.decode(Response.self, from: data)
            return response.record.data.users
        } catch {
            print(error)
            return []
        }
    }
}
