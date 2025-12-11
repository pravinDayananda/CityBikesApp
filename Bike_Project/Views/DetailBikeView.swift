//
//  DetailBikeView.swift
//  Exam_Pravin
//
//  Created by Pravin Dayananda on 2025-11-05.

import SwiftUI
import MapKit

struct DetailBikeView: View {
    let selectedBike: Bike
    @StateObject private var bikeController = BikeController.shared

    @State private var showErrorAlert : Bool = false
    @State private var alertTitle: String = ""
    @State private var alertMessage : String = ""
    @Environment(\.dismiss) private var dismiss
    
    
    var body: some View {
        NavigationView {
            Form {
               
                
                Section(header: Text(" Bike Location Details")) {
                    
                    Text("Country: \(selectedBike.location.country)")
                    
                    
                    }
                
                
                Section(header: Text("Map View")) {
                    Map {
                        Annotation(selectedBike.location.city,
                                   coordinate: CLLocationCoordinate2D(
                                    latitude: selectedBike.location.latitude,
                                    longitude: selectedBike.location.longitude
                                   )) {
                                       ZStack {
                                           RoundedRectangle(cornerRadius: 8)
                                               .fill(Color.green)
                                           Text("🚲")
                                               .padding(5)
                                       }
                                   }
                    }
                    .mapStyle(.hybrid(elevation: .realistic))
                    .frame(height: 300)
                    .cornerRadius(10)
                }
                Button(action: {
                    let companiesString = selectedBike.company?.joined(separator: ",")
                   
                    if bikeController.addFavorite(city: selectedBike.location.city, companies: companiesString) {
                    
                        alertTitle = "Success"
                        alertMessage = "\(selectedBike.location.city) was added to favorites!"
                    } else {
                
                        alertTitle = "Already Added"
                        alertMessage = "\(selectedBike.location.city) is already in your favorites or could not be saved."
                    }
                    
                    showErrorAlert = true
                }) {
                    Text("MARK AS FAVORITE")
                        .bold()
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green)
                        .foregroundColor(.black)
                        .cornerRadius(10)
                }
                
                .alert(isPresented: $showErrorAlert) {
                    Alert(
                        title: Text(alertTitle),
                        message: Text(alertMessage),
                        dismissButton: .default(Text("OK"))
                    )
                }
                .navigationTitle(selectedBike.location.city)
            }
        }
    }
}

