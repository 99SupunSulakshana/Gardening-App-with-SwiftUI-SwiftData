//
//  PestCellView.swift
//  GardenApp
//
//  Created by S Sulakshana on 2026-12-26.
//

import SwiftUI

struct PestCellView: View {
    
    let pest: Pest
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            ZStack{
                Circle()
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [Color.green.opacity(0.3),
                                                        Color.blue.opacity(0.3)]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 85, height: 85)
                    .shadow(color: Color.black.opacity(0.1), radius: 6, x: 0, y:4)
           
                    AsyncImage(url: pest.photo) { image in
                        image
                            .resizable()
                            .scaledToFill()
                            .frame(width: 75, height: 75)
                            .clipShape(Circle())
                            .shadow(color: Color.black.opacity(0.2), radius: 4, x: 0, y: 2)
                    } placeholder: {
                        Image(systemName: "photo")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 75, height: 75)
                            .clipShape(Circle())
                            .foregroundColor(.gray)
                            .shadow(color: Color.black.opacity(0.2), radius: 4, x: 0, y: 2)
                    }
            }
            
            VStack(alignment: .leading, spacing: 4){
                Text(pest.name)
                    .font(.headline)
                    .foregroundColor(.primary)
                
                Text(pest.body)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
            }

        }
    }
}

#Preview {
    PestCellView(pest: PreviewData.loadPests()[0])
}
