//
//  MyGardenScreen.swift
//  GardenApp
//
//  Created by S Sulakshana on 2026-12-06.
//

import SwiftUI
import SwiftData


struct MyGardenScreen: View {
    
    @Query private var myGardenVegetables: [MyGardenVegetable]
    
    var body: some View {
        List(myGardenVegetables){ myGarderVegetable in
            NavigationLink{
                NoteListScreen(myGardenVegetable: myGarderVegetable)
            } label: {
                MyGardenCellView(myGardenVegetable: myGarderVegetable)
            }
        }
        .listStyle(.plain)
        .navigationTitle("My Garden")
    }
}

#Preview {
    NavigationStack {
        NoteListScreen(myGardenVegetable: MyGardenVegetable(vegetable: PreviewData.loadVegetables()[0], plantOption: .seed))
    }
    
}
