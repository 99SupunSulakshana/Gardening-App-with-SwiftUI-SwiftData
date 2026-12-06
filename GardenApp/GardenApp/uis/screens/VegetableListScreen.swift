//
//  ContentView.swift
//  GardenApp
//
//  Created by S Sulakshana on 2026-11-15.
//

import SwiftUI

struct VegetableListScreen: View {
    
    @State var vegetables: [Vegetable] = []
    
    var body: some View {
        List(vegetables){ vegetable in
            NavigationLink{
                VegetableDetailScreen(vegetable: vegetable)
            } label: {
                VegetableCellView(vegetable: vegetable)
            }
        }
        .listStyle(.plain)
        .task {
            do {
                vegetables = try await PreviewData.loadVegetables()
            } catch {
                print(error.localizedDescription)
            }
            
        }
        .navigationTitle("Vegetables")
    }
}

#Preview {
    NavigationStack {
        VegetableListScreen()
    }
    
}
