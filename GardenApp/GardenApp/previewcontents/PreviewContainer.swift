//
//  PreviewContainer.swift
//  GardenApp
//
//  Created by S Sulakshana on 2026-11-26.
//


import Foundation
import SwiftData
import SwiftUI

struct SampleData: PreviewModifier {
    
    static func makeSharedContext() throws -> ModelContainer {
        previewContainer
    }
    
    func body(content: Content, context: ModelContainer) -> some View {
        content.modelContainer(context)
    }
}


extension PreviewTrait where T == Preview.ViewTraits {
    @MainActor static var sampleData: Self = .modifier(SampleData())
}

@MainActor
let previewContainer: ModelContainer = {
    
    let container = try! ModelContainer(for: Vegetable.self, MyGardenVegetable.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
    
    let vegetables = PreviewData.loadVegetables().prefix(5)
    
    let gardeningNotes = [
        Note(title: "Planting Schedule", body: "Tomatoes: Spring, Carrots: Early Summer, Spinach: Fall."),
        Note(title: "Watering Routine", body: "Deep water roses every Tuesday and Friday morning. Check soil moisture for potted herbs daily."),
        Note(title: "Compost Mix", body: "Aim for a 3:1 ratio of brown materials (dry leaves, cardboard) to green materials (kitchen scraps, grass clippings)."),
        Note(title: "Pest Control", body: "Spray neem oil on tomato leaves at dusk to deter aphids without harming pollinators."),
        Note(title: "Fertilizer Plan", body: "Feed fruiting plants with phosphorus-rich organic fertilizer every 3 weeks during peak bloom."),
        Note(title: "Seed Starting", body: "Start pepper and eggplant seeds indoors 8 weeks before the last expected frost date.")
    ]
    
    for vegetable in vegetables {
        container.mainContext.insert(vegetable)
    }
    
    for vegetable in vegetables {
        let myGardenVegetable = MyGardenVegetable(vegetable: vegetable, plantOption: .seed)
        let randomNumber = Int.random(in: 0...1)
        if randomNumber == 1 {
            myGardenVegetable.notes = gardeningNotes
        }
        
        let daysAgo = Int.random(in: 1...50)
        myGardenVegetable.datePlanted = Date().daysAgo(daysAgo)
        container.mainContext.insert(myGardenVegetable)
    }
    
    return container
}()
