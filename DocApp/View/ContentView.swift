//
//  ContentView.swift
//  DocApp
//
//  Created by Nikolay Borodin on 23/06/2026.
//

import SwiftUI
import Combine

struct ContentView: View {
    @StateObject var vm = ContentViewModel()
    @State private var path = NavigationPath()
    
    var body: some View {
        NavigationStack(path: $path) {
            ZStack {
                Color(.systemGray6)
                    .ignoresSafeArea()
                
                VStack(spacing: 12) {
                    Text("Педиатры")
                        .font(.title2)
                        .bold()
                    
                    SearchBar(text: $vm.searchText)
                    SortBar(vm: vm)
                    
                    List(vm.filteredUsers) { user in
                        Button {
                            path.append(Route.doctorDetail(user))
                        } label: {
                            DoctorRowView(user: user, vm: vm)
                        }
                        .buttonStyle(.plain)
                        .listRowInsets(EdgeInsets())
                        .listRowSeparator(.hidden)
                        .listRowBackground(Color.clear)
                    }
                    .listRowSpacing(15)
                    .scrollContentBackground(.hidden)
                    .onAppear {
                        vm.loadUsers()
                    }
                }
            }
            .navigationDestination(for: Route.self) { route in
                switch route {
                case.doctorDetail(let user):
                    DoctorDetailView(user: user, vm: vm, path: $path)
                case.prices(let user):
                    ServicePricesView(user: user)
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        vm.showFavoritesOnly.toggle()
                    } label: {
                        Image(systemName: vm.showFavoritesOnly ? "heart.fill" : "heart")
                            .foregroundStyle(.pink)
                    }
                }
            }
        }
    }
}

enum Route: Hashable {
    case doctorDetail(User)
    case prices(User)
}

#Preview {
    ContentView()
}
