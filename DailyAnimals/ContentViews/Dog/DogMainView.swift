//
//  DogMainView.swift
//  DailyAnimals
//
//  Created by Ryan Ferguson on 4/15/26.
//

import SwiftUI

struct DogMainView: View {
    @State private var dogImageURL: URL? = nil
    @State private var dogFact: String? = nil
    @State private var showSaveSheet: Bool = false
    @State private var showCollection: Bool = false
    @Binding var dogs: [Dog]

    var body: some View {
        NavigationStack {
            VStack {
                HStack(alignment: .top){
                    Spacer()
                    Text("Collection ")
                    Button {
                        showCollection = true
                    } label: {
                        Image(systemName: "archivebox.fill")
                    }
                    Text("   ")
                }.font(.system(size: 20))
                Spacer()
                VStack(spacing: 20) {
                    if let fact = dogFact {
                        Text(fact).font(.title2)
                    }
                    if let url = dogImageURL {
                        AsyncImage(url: url) { image in
                            image
                                .resizable()
                                .scaledToFit()
                                .cornerRadius(12)
                        } placeholder: {
                            ProgressView()
                        }
                        .frame(maxHeight: 400)
                        Button("Save Dog") {
                            showSaveSheet = true
                        }
                    } else {
                        Text("Press the button to load a dog!")
                            .foregroundStyle(.secondary)
                    }
                    
                    Button("Random Dog 🐶") {
                        Task { await fetchDog()
                            await fetchDogFact() }
                    }
                    .buttonStyle(.borderedProminent)
                }
                .padding()
            }
            .sheet(isPresented: $showSaveSheet) {
                if let url = dogImageURL, let fact = dogFact {
                        DogSaveSheet(imageURL: url, fact: fact, dogs: $dogs)
                    }
            }
            .navigationDestination(isPresented: $showCollection) {
                DogCollection(dogs: $dogs)
            }
        }
    }
    func fetchDog() async {
        if let url = await DogService.fetchDog() {
            dogImageURL = url
        }
    }
    func fetchDogFact() async {
        if let fact = await DogService.fetchFact() {
            dogFact = fact
        }
    }
}
