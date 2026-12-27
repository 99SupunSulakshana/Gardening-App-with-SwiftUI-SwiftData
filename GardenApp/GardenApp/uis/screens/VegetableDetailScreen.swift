//
//  VegetableDetailScreen.swift
//  GardenApp
//
//  Created by S Sulakshana on 2026-11-24.
//

import SwiftUI
import SwiftData

struct VegetableDetailScreen: View {
    let vegetable: Vegetable
    @Environment(\.modelContext) private var context
    
    @State private var showSeedOrSeedlingMenu: Bool = false
    
    private func saveVegetableToMyGarden(with plantOption: PlantOption) {
        
        let myGardenVegetable = MyGardenVegetable(
            vegetable: vegetable,
            plantOption: plantOption
        )
        
        context.insert(myGardenVegetable)
        do {
            try context.save()
            print("✅ Saved \(vegetable.name) to My Garden as \(plantOption.title)")
            if let storeURL = context.container.configurations.first?.url {
                print("📁 SwiftData store: \(storeURL.path(percentEncoded: false))")
            }
        } catch {
            print("❌ Failed to save \(vegetable.name): \(error.localizedDescription)")
        }
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16){
                AsyncImage(url: vegetable.thumbnailImage) { image in
                    image
                        .resizable()
                        .scaledToFit()
                        .cornerRadius(16)
                        .shadow(radius: 12)
                } placeholder: {
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color.gray.opacity(0.2))
                        .frame(height:200)
                        .overlay(
                            ProgressView()
                                .scaleEffect(1.5)
                                .progressViewStyle(CircularProgressViewStyle(tint: .gray))
                        )
                }
                .frame(maxWidth: .infinity, maxHeight: 300)
                .padding(.bottom, 8)
                
                Text(vegetable.body)
                    .font(.body)
                    .foregroundStyle(.secondary)
                    .lineSpacing(4)
                    .padding(.bottom, 8)
                
                Divider()
                
                Text("Quick Facts")
                    .font(.title2)
                    .fontWeight(.bold)
                
                DetailRow(icon: "leaf", title: "Seed Depth", value: vegetable.seedDepth)
               DetailRow(icon: "thermometer", title: "Germination Temp", value: vegetable.germinationSoilTemp)
               DetailRow(icon: "calendar", title: "Days to Germination", value: "\(vegetable.daysToGermination) days")
               DetailRow(icon: "sun.max", title: "Light Requirement", value: vegetable.light)
               DetailRow(icon: "drop", title: "Watering", value: vegetable.watering)
               DetailRow(icon: "leaf.arrow.triangle.circlepath", title: "Companions", value: vegetable.goodCompanions)
               DetailRow(icon: "exclamationmark.triangle", title: "Bad Companions", value: vegetable.badCompanions)
               DetailRow(icon: "heart.fill", title: "Health Benefits", value: vegetable.healthBenefits.isEmpty ? "N/A" : vegetable.healthBenefits)
                
                
                if let pests = vegetable.pests, pests.count > 0 {
                    DetailRow(icon: "ladybug", title: "Pests", value: pests.isEmpty ? "N/A":
                                pests.map{ $0.name }.joined(separator: ", "))
                }
                
                Divider()
                
                SectionHeader(title: "Growing Tips")
                
                Text(vegetable.growingDescription)
                    .font(.body)
                    .foregroundColor(.secondary)
                
            }.padding()
        }
        .toolbar(content: {
            ToolbarItem(placement: .topBarTrailing) {
                Button{
                    showSeedOrSeedlingMenu = true
                } label: {
                    Image(systemName: "plus")
                        .font(.title2)
                        .foregroundColor(.green)
                }
            }
        })
        .sheet(isPresented: $showSeedOrSeedlingMenu, content: {
            SeedOrseedlingView { plantOption in
                saveVegetableToMyGarden(with: plantOption)
            }
            .presentationDetents([.fraction(0.25)])
            .presentationBackground(Color(.systemGray6))
        })
        .navigationTitle(vegetable.name)
    }
}


struct SectionHeader: View {
    var title: String
    
    var body: some View {
        Text(title)
            .font(.headline)
            .foregroundColor(.primary)
        
    }
}


struct DetailRow: View {
    var icon:String
    var title: String
    var value: String
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .foregroundColor(.green)
                .frame(width: 24, height: 24)
            
            VStack(alignment: .leading) {
                Text(title)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Text(value)
                    .font(.caption2)
                    .foregroundColor(.primary)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    NavigationStack{
        VegetableDetailScreen(vegetable: PreviewData.loadVegetables()[0])
    }.modelContainer(previewContainer)
  
}
