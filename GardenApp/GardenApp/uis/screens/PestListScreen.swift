//
//  PestListScreen.swift
//  GardenApp
//
//  Created by S Sulakshana on 2026-12-26.
//

import SwiftUI

struct PestListScreen: View {
    
    let pests: [Pest]
    
    var body: some View {
        List(pests) { pest in
            PestCellView(pest: pest)
        }.listStyle(.plain)
            .navigationTitle("Pests")
    }
}

#Preview {
    NavigationStack {
        PestListScreen(pests: PreviewData.loadPests())
    }
}
