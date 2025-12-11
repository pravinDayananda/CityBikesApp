//
//  FavouriteBikeView.swift
//  Exam_Pravin
//
//  Created by Pravin Dayananda on 2025-11-05.
//


import SwiftUI

struct FavoriteBikeView: View {
    @ObservedObject var bikeController = BikeController.shared
    @State private var favoriteToDelete: FavoriteCountry?
    @State private var showDeleteAlert = false

    var body: some View {
        NavigationStack {
            List {
                Text("Favoutie Cities ")
                                .font(.system(size: 28, weight: .bold, design: .rounded))
                                .foregroundColor(.red)
                                .padding(.vertical, 10)
                                .frame(maxWidth: .infinity)
                                .multilineTextAlignment(.center)
               
                ForEach(bikeController.favorites, id: \.self) { favorite in
                    VStack(alignment: .leading, spacing: 4) {
                      
                        Text(favorite.name ?? "Unknown City")
                            .font(.headline)
                        
    
                        if let companies = favorite.value(forKey: "companies") as? String,
                           !companies.isEmpty {
                            Text(companies)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        } else {
                            Text("No companies listed")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                        }
                    }
                    .padding(.vertical, 5)
                    .onTapGesture {
                        favoriteToDelete = favorite
                        showDeleteAlert = true
                    }
                    .swipeActions {
                        Button(role: .destructive) {
                            favoriteToDelete = favorite
                            showDeleteAlert = true
                        } label: {
                            Label("Delete", systemImage: "trash")
                        }
                    }
                }
            }
           
            .onAppear {
                bikeController.fetchFavorites()
            }
            .alert("Delete Favorite?", isPresented: $showDeleteAlert) {
                Button("Delete", role: .destructive) {
                    guard let favorite = favoriteToDelete else { return }
                    bikeController.deleteFavorite(favorite)
                    favoriteToDelete = nil
                }
                Button("Cancel", role: .cancel) {
                    favoriteToDelete = nil
                }
            } message: {
                Text("Are you sure you want to remove this city from your favorites?")
            }
        }
    }
}

