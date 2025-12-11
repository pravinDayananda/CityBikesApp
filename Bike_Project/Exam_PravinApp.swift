//
//  Exam_PravinApp.swift
//  Exam_Pravin
//
//  Created by Pravin Dayananda on 2025-11-05.
//

import SwiftUI

@main
struct Exam_PravinApp: App {
    
    
@StateObject private var bikeController = BikeController.shared
    
    var body: some Scene {
        WindowGroup {
            MainTabView().environmentObject(bikeController)
        }
    }
}
struct MainTabView: View {
    var body: some View {
        TabView {
            
            ContentView()
                .tabItem {
                    Text("City Bikes")
                        .font(.headline)
                }
            
           
            FavoriteBikeView()
                .tabItem {
                Text("Favorites")
                        .font(.headline) 
                }
        }
    }
}

