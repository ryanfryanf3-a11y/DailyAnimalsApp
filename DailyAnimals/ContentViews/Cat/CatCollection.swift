//
//  CatCollection.swift
//  DailyAnimals
//
//  Created by Ryan Ferguson on 4/13/26.
//

import SwiftUI

struct CatCollection: View {
    @Binding var cats: [Cat]
    @State private var selectedCat: Cat? = nil
    
    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                ForEach(cats) { cat in
                    HStack(spacing: 16) {
                        AsyncImage(url: cat.imageURL) { image in
                            image
                                .resizable()
                                .scaledToFill()
                        } placeholder: {
                            ProgressView()
                        }
                        .frame(width: 60, height: 60)
                        .cornerRadius(8)
                        
                        Text(cat.name)
                            .font(.headline)
                        
                        Spacer()
                        
                        Image(systemName: cat.icon)
                            .font(.title2)
                    }
                    .padding(.horizontal)
                    .onTapGesture {
                        selectedCat = cat
                    }
                }
            }
            .padding(.top)
        }
        .navigationTitle("Collection")
        .sheet(item: $selectedCat) { cat in
            CatDetailSheet(cat: cat)
        }
    }
}
struct CatDetailSheet: View {
    let cat: Cat
    @Environment(\.dismiss) var dismiss

    var body: some View {
        VStack(spacing: 20) {
            AsyncImage(url: cat.imageURL) { image in
                image
                    .resizable()
                    .scaledToFit()
                    .cornerRadius(12)
            } placeholder: {
                ProgressView()
            }
            .frame(maxHeight: 400)

            Text(cat.fact)
                .font(.title)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            Spacer()
        }
        .padding(.top)
    }
}
