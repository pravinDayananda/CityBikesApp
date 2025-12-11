//
//  BikeController.swift
//  Exam_Pravin
//
//  Created by Pravin Dayananda on 2025-11-06.
//


import Foundation
import CoreData
import SwiftUI

class BikeController: ObservableObject {
    static let shared = BikeController()

  
    private var viewContext: NSManagedObjectContext? {
        PersistenceController.shared.container.viewContext
    }
    
    @Published var favorites: [FavoriteCountry] = []
    private let ENTITY_FAVORITE = "FavoriteCountry"
    
    private init() {
        fetchFavorites()
    }
    
    private func saveContext() -> Bool {
        guard let context = viewContext else {
            print(#function, " viewContext is nil.")
            return false
        }
        
        guard context.hasChanges else { return false }
        
        do {
            try context.save()
            print(#function, "Data saved successfully.")
            fetchFavorites()
            return true
        } catch {
            print(#function, " Failed to save data: \(error.localizedDescription)")
            return false
        }
    }
    
  
    func fetchFavorites() {
        guard let context = viewContext else {
            print(#function, " viewContext is nil.")
            return
        }
        
        let request: NSFetchRequest<FavoriteCountry> = FavoriteCountry.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(key: "name", ascending: true)]
        
        do {
            favorites = try context.fetch(request)
            print(#function, " \(favorites.count) favorites found.")
        } catch {
            print(#function, "Could not fetch favorites: \(error.localizedDescription)")
        }
    }
    

    func addFavorite(city: String, companies: String? = nil) -> Bool {
    
        guard let context = viewContext else {
            print("viewContext is nil. Cannot save favorite.")
            return false
        }

        
        if favorites.contains(where: { $0.name == city }) {
            print(" \(city) is already in your favorites!")
            return false
        }

        let newFavorite = NSEntityDescription.insertNewObject(
            forEntityName: self.ENTITY_FAVORITE,
            into: context
        ) as! FavoriteCountry

        newFavorite.id = UUID()
        newFavorite.name = city
        newFavorite.companies = companies


        let saved = saveContext()
        if saved {
            print(" \(city) added to favorites!")
        }
        return saved
    }


    
  
    func deleteFavorite(_ favorite: FavoriteCountry) -> Bool {
        guard let context = viewContext else {
            print(#function, "viewContext is nil.")
            return false
        }
        
        context.delete(favorite)
        return saveContext()
    }
    
    
   
}
