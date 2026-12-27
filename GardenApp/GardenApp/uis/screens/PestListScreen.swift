//
//  PestListScreen.swift
//  GardenApp
//
//  Created by S Sulakshana on 2026-12-26.
//

import SwiftUI

struct PestListScreen: View {
    
    let pests: [Pest]
    
    @State private var search: String = ""
    
    private var filteredPests: [Pest] {
        if search.isEmptyOrWhiteSpace {
            return pests
        } else {
            return pests.filter { $0.name.localizedCaseInsensitiveContains(search)}
        }
    }
    
    
    var body: some View {
        List(filteredPests) { pest in
            NavigationLink {
                PestDetailScreen(pest: pest)
            } label: {
                PestCellView(pest: pest)
            }
        }
        .searchable(text: $search)
        .listStyle(.plain)
            .navigationTitle("Pests")
    }
}

#Preview {
    NavigationStack {
        PestListScreen(pests: PreviewData.loadPests())
    }
}
