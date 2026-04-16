//
//  FoxSaveSheet.swift
//  DailyAnimals
//
//  Created by Ryan Ferguson on 4/16/26.
//

import SwiftUI

struct FoxSaveSheet: View {
    let imageURL: URL
    let fact: String
    @Binding var foxes: [Fox]
    @Environment(\.dismiss) var dismiss

    @State private var name: String = "JIMMY"
    @State private var selectedIcon: String = "Ring-ding-ding-ding-dingeringeding! Gering-ding-ding-ding-dingeringeding! Gering-ding-ding-ding-dingeringeding!"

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
            
            Text("What does \(name) Say?").font(.title)

            Picker("Choose a Sound", selection: $selectedIcon) {
                Text("Ring-ding-ding-ding-dingeringeding! Gering-ding-ding-ding-dingeringeding! Gering-ding-ding-ding-dingeringeding!").tag("Ring-ding-ding-ding-dingeringeding! Gering-ding-ding-ding-dingeringeding! Gering-ding-ding-ding-dingeringeding!")
                Text("Wa-pa-pa-pa-pa-pa-pow! Wa-pa-pa-pa-pa-pa-pow! Wa-pa-pa-pa-pa-pa-pow!").tag("Wa-pa-pa-pa-pa-pa-pow! Wa-pa-pa-pa-pa-pa-pow! Wa-pa-pa-pa-pa-pa-pow!")
                Text("Hatee-hatee-hatee-ho! Hatee-hatee-hatee-ho! Hatee-hatee-hatee-ho!").tag("Hatee-hatee-hatee-ho! Hatee-hatee-hatee-ho! Hatee-hatee-hatee-ho!")
                Text("Joff-tchoff-tchoffo-tchoffo-tchoff! Tchoff-tchoff-tchoffo-tchoffo-tchoff! Joff-tchoff-tchoffo-tchoffo-tchoff!").tag("Joff-tchoff-tchoffo-tchoffo-tchoff! Tchoff-tchoff-tchoffo-tchoffo-tchoff! Joff-tchoff-tchoffo-tchoffo-tchoff!")
            }
            .pickerStyle(.wheel)

            HStack {
                Spacer()
                Button("Confirm") {
                    let newFox = Fox(imageURL: imageURL, name: name, icon: selectedIcon, fact: fact)
                    foxes.append(newFox)
                    dismiss()
                }
                .buttonStyle(.borderedProminent)
                .padding()
            }
        }
    }
}
