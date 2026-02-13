//
//  MyFitnessIOS26App.swift
//  MyFitnessIOS26
//
//  Created by user292676 on 2/13/26.
//

import SwiftUI
import CoreData

@main
struct MyFitnessIOS26App: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
