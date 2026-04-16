//
//  DogCollection.swift
//  DailyAnimals
//
//  Created by Ryan Ferguson on 4/15/26.
//

import SwiftUI

struct DogCollection: View {
    @Binding var dogs: [Dog]
    @State private var selectedDog: Dog? = nil
    
    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                ForEach(dogs) { dog in
                    HStack(spacing: 16) {
                        AsyncImage(url: dog.imageURL) { image in
                            image
                                .resizable()
                                .scaledToFill()
                        } placeholder: {
                            ProgressView()
                        }
                        .frame(width: 60, height: 60)
                        .cornerRadius(8)
                        
                        Text(dog.name)
                            .font(.headline)
                        
                        Spacer()
                        
                        Image(systemName: dog.icon)
                            .font(.title2)
                    }
                    .padding(.horizontal)
                    .onTapGesture {
                        selectedDog = dog
                    }
                }
            }
            .padding(.top)
        }
        .navigationTitle("Collection")
        .sheet(item: $selectedDog) { dog in
            DogDetailSheet(dog: dog)
        }
    }
}
struct DogDetailSheet: View {
    let dog: Dog
    @Environment(\.dismiss) var dismiss

    var body: some View {
        VStack(spacing: 20) {
            AsyncImage(url: dog.imageURL) { image in
                image
                    .resizable()
                    .scaledToFit()
                    .cornerRadius(12)
            } placeholder: {
                ProgressView()
            }
            .frame(maxHeight: 400)

            Text(dog.fact)
                .font(.title2)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            Spacer()
        }
        .padding(.top)
    }
}
