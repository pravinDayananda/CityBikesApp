//
//  BikeViewModel.swift
//  Exam_Pravin
//
//  Created by Pravin Dayananda on 2025-11-05.
//

import Foundation
import SwiftUI

class BikeViewModel: ObservableObject {
    @Published var bikes: [Bike] = []
    
    func fetchBikes() {
        let bikeURL = URL(string: "https://api.citybik.es/v2/networks")!
        
        var request = URLRequest(url: bikeURL)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            
            if let err = error {
                print("Error fetching bikes: \(err.localizedDescription)")
                return
            }
            
            guard let data = data else {
                print("Bike data is empty!")
                return
            }
            
            do {
                let decoded = try JSONDecoder().decode(BikeResponse.self, from: data)
                
                DispatchQueue.main.async {
                    self.bikes = decoded.networks
                }
                
            } catch let jsonError {
                print("Failed to decode JSON: \(jsonError)")
            }
            
        }
        
        task.resume()
    }
}
