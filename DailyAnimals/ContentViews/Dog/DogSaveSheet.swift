//
//  DogSaveSheet.swift
//  DailyAnimals
//
//  Created by Ryan Ferguson on 4/15/26.
//

import SwiftUI

struct DogSaveSheet: View {
    let imageURL: URL
    let fact: String
    @Binding var dogs: [Dog]
    @Environment(\.dismiss) var dismiss

    @State private var name: String = "JIMMY"
    @State private var selectedIcon: String = "baseball"

    var body: some View {
        VStack(spacing: 20) {
            AsyncImage(url: imageURL) { image in
                image
                    .resizable()
                    .scaledToFit()
                    .cornerRadius(12)
            } placeholder: {
                ProgressView()
            }
            .frame(maxHeight: 300)

            TextField("Enter a name", text: $name)
                .textFieldStyle(.roundedBorder)
                .padding(.horizontal).font(.title2)
            
            Text("\(name)'s Favorite Toy:").font(.title)

            Picker("Choose an Icon", selection: $selectedIcon) {
                Label("Ball", systemImage: "baseball").tag("baseball")
                Label("Shoe", systemImage: "shoe").tag("shoe")
                Label("Teddybear", systemImage: "teddybear").tag("teddybear")
                Label("TV", systemImage: "tv").tag("tv")
            }
            .pickerStyle(.wheel)

            HStack {
                Spacer()
                Button("Confirm") {
                    let newDog = Dog(imageURL: imageURL, name: name, icon: selectedIcon, fact: fact)
                    dogs.append(newDog)
                    dismiss()
                }
                .buttonStyle(.borderedProminent)
                .padding()
            }
        }
    }
}
