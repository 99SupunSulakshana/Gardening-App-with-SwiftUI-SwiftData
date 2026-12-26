//
//  ContentView.swift
//  GardenApp
//
//  Created by S Sulakshana on 2026-11-15.
//

import SwiftUI

struct VegetableListScreen: View {
    
    let vegetables: [Vegetable]
    
    var body: some View {
        List(vegetables){ vegetable in
            NavigationLink{
                VegetableDetailScreen(vegetable: vegetable)
            } label: {
                VegetableCellView(vegetable: vegetable)
            }
        }
        .listStyle(.plain)
        .navigationTitle("Vegetables")
    }
}

#Preview {
    NavigationStack {
        VegetableListScreen(vegetables: PreviewData.loadVegetables())
    }
    
}
