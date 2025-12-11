//
//  BikeResponse.swift
//  Exam_Pravin
//
//  Created by Pravin Dayananda on 2025-11-05.
//

import Foundation

struct BikeResponse: Codable{
    let networks: [Bike]
}

struct Bike: Identifiable, Codable{
    
    let id : String
    let name: String
    let company: [String]?
    let location : Location
}

struct Location: Codable {
    let latitude: Double
    let longitude: Double
    let city: String
    let country: String
}
