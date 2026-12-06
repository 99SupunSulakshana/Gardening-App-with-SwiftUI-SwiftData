//
//  PreviewContainer.swift
//  GardenApp
//
//  Created by S Sulakshana on 2026-11-26.
//


import Foundation
import SwiftData

let previewContainer: ModelContainer = {
    
    let container = try! ModelContainer(for: Vegetable.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
    
    return container
}()
