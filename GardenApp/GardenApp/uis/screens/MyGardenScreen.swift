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
    @Environment(\.modelContext) private var context
    
    private func deleteMyGardenVegetable(at offsets: IndexSet){
        offsets.forEach { index in
            let myGardenVegetable = myGardenVegetables[index]
            context.delete(myGardenVegetable)
            try? context.save()
        }
    }
    
    var body: some View {
        List {
            ForEach(myGardenVegetables){ myGardenVegetable in
                NavigationLink{
                    NoteListScreen(myGardenVegetable: myGardenVegetable)
                } label: {
                    MyGardenCellView(myGardenVegetable: myGardenVegetable)
                }
            }.onDelete(perform: deleteMyGardenVegetable)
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
