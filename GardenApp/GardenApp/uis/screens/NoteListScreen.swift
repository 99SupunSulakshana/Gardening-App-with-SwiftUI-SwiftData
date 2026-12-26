//
//  NoteListScreen.swift
//  GardenApp
//
//  Created by S Sulakshana on 2026-12-13.
//

import SwiftUI
import SwiftData

struct NoteListScreen: View {
    
    let myGardenVegetable: MyGardenVegetable
    @State private var addNotePresented: Bool = false
    
    var body: some View {
        
        List(myGardenVegetable.notes ?? []){note in
            NoteCellView(note: note, placeHolderImage: myGardenVegetable.vegetable.thumbnailImage)
        }
        .navigationTitle(myGardenVegetable.vegetable.name)
            .toolbar{
                ToolbarItem(placement: .topBarTrailing){
                    Button("Add Note"){
                        addNotePresented = true
                    }
                }
            }.sheet(isPresented: $addNotePresented){
                NavigationStack {
                    AddNoteScreen(myGardenVegetable: myGardenVegetable)
                }
            }
    }
}

#Preview(traits: .sampleData) {
    @Previewable @Query var  myGardernVegetables: [MyGardenVegetable]
    NavigationStack {
        NoteListScreen(myGardenVegetable: myGardernVegetables[0])
    }
}
