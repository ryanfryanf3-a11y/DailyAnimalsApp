//
//  ContentView.swift
//  DailyAnimals
//
//  Created by Ryan Ferguson on 4/13/26.
//

import SwiftUI

struct ContentView: View {
    @State private var catImageURL: URL? = nil
    @State private var catFact: String? = nil
    @State private var showSaveSheet: Bool = false
    @State private var showCollection: Bool = false
    @State private var cats: [Cat] = []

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
                    if let fact = catFact {
                        Text(fact).font(.largeTitle)
                    }
                    if let url = catImageURL {
                        AsyncImage(url: url) { image in
                            image
                                .resizable()
                                .scaledToFit()
                                .cornerRadius(12)
                        } placeholder: {
                            ProgressView()
                        }
                        .frame(maxHeight: 400)
                        Button("Save Cat") {
                            showSaveSheet = true
                        }
                    } else {
                        Text("Press the button to load a cat!")
                            .foregroundStyle(.secondary)
                    }
                    
                    Button("Random Cat 🐱") {
                        Task { await fetchCat()
                            await fetchCatFact() }
                    }
                    .buttonStyle(.borderedProminent)
                }
                .padding()
            }
            .sheet(isPresented: $showSaveSheet) {
                if let url = catImageURL, let fact = catFact {
                        SaveSheet(imageURL: url, fact: fact, cats: $cats)
                    }
            }
            .navigationDestination(isPresented: $showCollection) {
                CatCollection(cats: $cats)
            }
        }
    }
    func fetchCat() async {
        if let url = await CatService.fetchCat() {
            catImageURL = url
        }
    }
    func fetchCatFact() async {
        if let fact = await CatService.fetchFact() {
            catFact = fact
        }
    }
}
#Preview {
    ContentView()
}
