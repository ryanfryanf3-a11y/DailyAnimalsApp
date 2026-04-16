//
//  FoxCollection.swift
//  DailyAnimals
//
//  Created by Ryan Ferguson on 4/16/26.
//

import SwiftUI

struct FoxCollection: View {
    @Binding var foxes: [Fox]
    @State private var selectedFox: Fox? = nil
    
    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                ForEach(foxes) { fox in
                    HStack(spacing: 16) {
                        AsyncImage(url: fox.imageURL) { image in
                            image
                                .resizable()
                                .scaledToFill()
                        } placeholder: {
                            ProgressView()
                        }
                        .frame(width: 60, height: 60)
                        .cornerRadius(8)
                        
                        Text(fox.name)
                            .font(.headline)
                        
                        Spacer()
                    }
                    .padding(.horizontal)
                    .onTapGesture {
                        selectedFox = fox
                    }
                }
            }
            .padding(.top)
        }
        .navigationTitle("Collection")
        .sheet(item: $selectedFox) { fox in
            FoxDetailSheet(fox: fox)
        }
    }
}
struct FoxDetailSheet: View {
    let fox: Fox
    @Environment(\.dismiss) var dismiss

    var body: some View {
        VStack(spacing: 20) {
            AsyncImage(url: fox.imageURL) { image in
                image
                    .resizable()
                    .scaledToFit()
                    .cornerRadius(12)
            } placeholder: {
                ProgressView()
            }
            .frame(maxHeight: 400)

            Text(fox.icon)
                .font(.title)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            Spacer()
        }
        .padding(.top)
    }
}
