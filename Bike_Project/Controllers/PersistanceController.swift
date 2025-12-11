//
//  PersistanceController.swift
//  Exam_Pravin
//
//  Created by Pravin Dayananda on 2025-11-06.
//

import Foundation
import CoreData


class PersistenceController: ObservableObject {
    
    static let shared = PersistenceController()
    
    let container: NSPersistentContainer
    
    private init() {
        self.container = NSPersistentContainer(name: "Model")
        
      
        
        self.container.loadPersistentStores { description, error in
            if let error {
                print(#function, "Unable to access LibraryModel \(error.localizedDescription)")
            }
            print(#function, "LibraryModel loaded... \(description)")
        }
    }
}
