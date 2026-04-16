//
//  CatSaveSheet.swift
//  DailyAnimals
//
//  Created by Ryan Ferguson on 4/15/26.
//

import SwiftUI

struct CatSaveSheet: View {
    let imageURL: URL
    let fact: String
    @Binding var cats: [Cat]
    @Environment(\.dismiss) var dismiss

    @State private var name: String = "JIMMY"
    @State private var selectedIcon: String = "fish.fill"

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
            
            Text("\(name)'s Favorite Food:").font(.title)

            Picker("Choose an Icon", selection: $selectedIcon) {
                Label("Fish", systemImage: "fish.fill").tag("fish.fill")
                Label("Shoe", systemImage: "shoe").tag("shoe")
                Label("Leaf", systemImage: "leaf.fill").tag("leaf.fill")
                Label("Ladybug", systemImage: "ladybug").tag("ladybug")
            }
            .pickerStyle(.wheel)

            HStack {
                Spacer()
                Button("Confirm") {
                    let newCat = Cat(imageURL: imageURL, name: name, icon: selectedIcon, fact: fact)
                    cats.append(newCat)
                    dismiss()
                }
                .buttonStyle(.borderedProminent)
                .padding()
            }
        }
    }
}
