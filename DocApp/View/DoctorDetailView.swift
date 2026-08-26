//
//  DoctorDetailView.swift
//  DocApp
//
//  Created by Nikolay Borodin on 16/08/2026.
//

import SwiftUI

struct DoctorDetailView: View {
    let user: User
    @ObservedObject var vm: ContentViewModel
    @State private var selectedSlot: ReceptionTime?
    @Binding var path: NavigationPath
    
    var body: some View {
        ZStack {
            Color(.systemGray6)
                .ignoresSafeArea()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                   header
                   infoRows
                   priceCard
                }
                .padding()
            }
            .safeAreaInset(edge: .bottom) {
                bookButton
                    .padding()
                    .background(.thinMaterial)
            }
            .navigationTitle(user.specialization.first?.name ?? "Педиатр")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
    
    private var header: some View {
        HStack(alignment: .top, spacing: 16) {
            AsyncImage(url: URL(string: user.avatar ?? "")) { phase in
                if let image = phase.image {
                    image.resizable()
                         .scaledToFill()
                } else {
                    Image(systemName: "person.circle.fill")
                        .resizable()
                        .foregroundStyle(.gray.opacity(0.3))
                }
            }
            .frame(width: 50, height: 50)
            .clipShape(Circle())
            
            VStack(alignment: .leading, spacing: 2) {
                Text(user.lastName).bold()
                Text("\(user.firstName) \(user.patronymic)")
            }
            
            Spacer()
            
        }
    }
    
    private var infoRows: some View {
            VStack(alignment: .leading, spacing: 16) {
                infoRow(icon: "clock", text: "Опыт работы: \(user.seniorityText)")
                
                if user.category != 0 {
                    infoRow(icon: "cross.case", text: user.categoryLabel)
                }
                
                if let university = user.higherEducation.first?.university {
                    infoRow(icon: "graduationcap", text: university)
                }
                
                if let organization = user.workExpirience.first?.organization {
                    infoRow(icon: "mappin", text: organization)
                }
            }
        }
    
    private func infoRow(icon: String, text: String) -> some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundStyle(.gray)
                .frame(width: 20)
            Text(text)
                .foregroundStyle(.gray)
        }
    }
    
    private var priceCard: some View {
        HStack {
            Text("Стоимость услуг")
                .foregroundStyle(.primary)
            Spacer()
            Text(user.minPriceText)
                .bold()
        }
        .padding()
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
    
    private var bookButton: some View {
        Button {
            path.append(Route.prices(user))
        } label: {
            Text(user.hasAvailableSlots ? "Записаться" : "Нет свободного расписания")
                .frame(maxWidth: .infinity)
                .padding()
                .background(user.hasAvailableSlots ? Color.pink : Color.gray.opacity(0.3))
                .foregroundStyle(.white)
                .clipShape(RoundedRectangle(cornerRadius: 12))
        }
        .buttonStyle(.plain)
        .disabled(!user.hasAvailableSlots)
    }
}
