//
//  ServicePricesView.swift
//  DocApp
//
//  Created by Nikolay Borodin on 16/08/2026.
//

import SwiftUI

struct ServicePricesView: View {
    let user: User
    
    private var services: [(title: String, duration: String, price: Int)] {
        var result: [(String, String, Int)] = []
        
        if user.videoChatPrice > 0 {
            result.append(("Видеоконсультация", "30 мин", user.videoChatPrice))
        }
        if user.textChatPrice > 0 {
            result.append(("Чат с врачом", "30 мин", user.textChatPrice))
        }
        if user.homePrice > 0 {
            result.append(("Вызов на дом", "На дом", user.homePrice))
        }
        if user.hospitalPrice > 0 {
            result.append(("Прием в клинике", "В клинике", user.hospitalPrice))
        }
        
        return result
    }
    
    var body: some View {
        ZStack {
            Color(.systemGray6)
                .ignoresSafeArea()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    ForEach(services, id: \.title) { service in
                        VStack(alignment: .leading, spacing: 8) {
                            Text(service.title)
                                .font(.headline)
                            
                            HStack {
                                Text(service.duration)
                                Spacer()
                                Text("\(service.price)")
                                    .bold()
                            }
                            .padding()
                            .background(Color.white)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Стоимость услуг")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
