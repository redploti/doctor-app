//
//  DoctorCell.swift
//  DocApp
//
//  Created by Nikolay Borodin on 24/07/2026.
//

import SwiftUI

struct DoctorRowView: View {
    let user: User
    @ObservedObject var vm: ContentViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top, spacing: 10) {
                AsyncImage(url: URL(string: user.avatar ?? "")) { phase in
                    if let image = phase.image {
                        image.resizable().scaledToFill()
                    } else {
                        Image(systemName: "person.circle.fill")
                            .resizable()
                            .foregroundColor(.gray.opacity(0.3))
                    }
                }
                .frame(width: 50, height: 50)
                .clipShape(Circle())
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(user.lastName).bold()
                    Text("\(user.firstName) \(user.patronymic)").bold()
                    StarRatingView(rating: user.ratingsRating)
                    Text("\(user.specialization.first?.name ?? "Педиатр") • стаж \(user.seniorityText)").foregroundStyle(.gray)
                    Text(user.minPriceText)
                        .bold()
                }
                
                Spacer()
                
                Button {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                        vm.toggleFavorite(user)
                    }
                } label: {
                    Image(systemName: vm.isFavorite(user) ? "heart.fill" : "heart")
                        .foregroundStyle(vm.isFavorite(user) ? .pink : .gray)
                }
                .buttonStyle(.plain)
            }
            
            if user.hasAvailableSlots {
                Button("Записаться") {
                    
                }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.pink)
                    .foregroundColor(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            } else {
                Text("Нет свободного расписания")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.gray.opacity(0.15))
                    .foregroundColor(.black)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
        }
        .padding()
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        //.padding(.horizontal)
    }
}

struct StarRatingView: View {
    let rating: Double
    var maxRating: Int = 5
    var size: CGFloat = 14
    
    var body: some View {
        HStack(spacing: 2) {
            ForEach(0..<maxRating, id: \.self) { index in
                starView(for: index)
            }
        }
    }
    
    @ViewBuilder
    private func starView(for index: Int) -> some View {
        let fillAmount = min(max(rating - Double(index),0),1)
        
        ZStack(alignment: .leading) {
            Image(systemName: "star.fill")
                .foregroundColor(.gray.opacity(0.25))
            
            Image(systemName: "star.fill")
                .foregroundColor(.pink)
                .mask (
                    GeometryReader { geo in
                        Rectangle()
                            .frame(width: geo.size.width * fillAmount)
                    }
                )
        }
        .font(.system(size: size))
    }
}
