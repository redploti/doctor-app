//
//  TabView.swift
//  DocApp
//
//  Created by Nikolay Borodin on 30/07/2026.
//

import SwiftUI

struct RootView: View {
    @State private var selectedTab: Tab = .main
    @State private var unreadChatCount: Int = 1
    
    var body: some View {
        TabView(selection: $selectedTab) {
            ContentView()
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Главная")
                }
                .tag(Tab.main)
            
            AppointmentsView()
                .tabItem {
                    Image(systemName: "calendar")
                    Text("Приемы")
                }
                .tag(Tab.appointments)
            
            ChatView()
                .tabItem {
                    Image(systemName: "message.fill")
                    Text("Чат")
                }
                .tag(Tab.chat)
                .badge(unreadChatCount > 0 ? "\(unreadChatCount)" : nil)
            
            ProfileView()
                .tabItem {
                    Image(systemName: "person.fill")
                    Text("Профиль")
                }
                .tag(Tab.profile)
        }
        .tint(.pink)
    }
}

enum Tab {
    case main
    case appointments
    case chat
    case profile
}

struct AppointmentsView: View {
    var body: some View {
        Text("Приемы")
    }
}

struct ChatView: View {
    var body: some View {
        Text("Чат")
    }
}

struct ProfileView: View {
    var body: some View {
        Text("Профиль")
    }
}
