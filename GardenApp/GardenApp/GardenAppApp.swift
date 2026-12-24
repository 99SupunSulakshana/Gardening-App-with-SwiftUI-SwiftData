//
//  GardenAppApp.swift
//  GardenApp
//
//  Created by S Sulakshana on 2026-11-15.
//

import SwiftUI

@main
struct GardenAppApp: App {
    var body: some Scene {
        WindowGroup {
            VegetableTabBarScreen()
                .modelContainer(for: [Vegetable.self, MyGardenVegetable.self, Note.self])
        }
    }
}
