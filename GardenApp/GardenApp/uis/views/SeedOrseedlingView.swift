//
//  SeedOrseedlingView.swift
//  GardenApp
//
//  Created by S Sulakshana on 2026-11-25.
//

import SwiftUI

enum PlantOption: String, Codable {
    case seed
    case seedling
    
    var title: String {
        switch self {
        case .seed:
            return "Seed"
        case .seedling:
            return "Seedling"
        }
    }
    
    var icon: String {
        switch self {
        case .seed:
            return "leaf.fill"
        case .seedling:
            return "leaf.arrow.circlepath"
        }
    }
    
}

struct OptionView: View {
    
    let option: PlantOption
    let action: (PlantOption) -> Void
    
    var body: some View {
        Button(action: {
            action(option)
        }) {
            VStack(spacing: 8) {
                Image(systemName: option.icon)
                    .font(.system(size: 36))
                    .foregroundStyle(.green)
                Text(option.title)
                    .font(.subheadline)
                    .foregroundStyle(.blue)
            }
            .frame(width: 120, height: 120)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.green.opacity(0.1))
            )
        }
        .buttonStyle(.plain)
    }
}

struct SeedOrseedlingView: View {
    
    @Environment(\.dismiss) private var dismiss
    let onSelected: (PlantOption) -> Void
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Choose a Plant")
                .font(.headline)
            HStack(spacing: 24) {
                OptionView(option: .seed) { option in
                    onSelected(option)
                    dismiss()
                }
                OptionView(option: .seedling) { option in
                    onSelected(option)
                    dismiss()
                }
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .clipShape(RoundedRectangle(cornerRadius: 16.0, style: .continuous))
        .padding()
    }
}

#Preview {
    SeedOrseedlingView(onSelected: { _ in})
}
