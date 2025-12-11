//
//  ContentView.swift
//  Exam_Pravin
//
//  Created by Pravin Dayananda on 2025-11-05.
//

import SwiftUI

struct ContentView: View {
    
    @ObservedObject var bikeViewModel = BikeViewModel()
    
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                
                Text("Cities with Bikes")
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                    .foregroundColor(.blue)
                    .padding(.vertical, 10)
                    .frame(maxWidth: .infinity)
                    .multilineTextAlignment(.center)
                
                List(bikeViewModel.bikes) { bike in
                    NavigationLink(destination: DetailBikeView(selectedBike: bike)) {
                        Text(bike.location.city)
                            .font(.headline)
                    }
                }
            }
           
            .onAppear {
                bikeViewModel.fetchBikes()
            }
        }
    }
}
