//
//  FoxMainView.swift
//  DailyAnimals
//
//  Created by Ryan Ferguson on 4/16/26.
//

import SwiftUI

struct FoxMainView: View {
    @State private var foxImageURL: URL? = nil
    @State private var foxFact: String = "Unfortunately no API for Fox Facts has been found at this time :("
    @State private var showSaveSheet: Bool = false
    @State private var showCollection: Bool = false
    @Binding var foxes: [Fox]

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
                    if let url = foxImageURL {
                        Text(foxFact).font(.largeTitle)
                        AsyncImage(url: url) { image in
                            image
                                .resizable()
                                .scaledToFit()
                                .cornerRadius(12)
                        } placeholder: {
                            ProgressView()
                        }
                        .frame(maxHeight: 400)
                        Button("Save Fox") {
                            showSaveSheet = true
                        }
                    } else {
                        Text("Press the button to load a fox!")
                            .foregroundStyle(.secondary)
                    }
                    
                    Button("Random Fox 🦊") {
                        Task { await fetchFox()}
                    }
                    .buttonStyle(.borderedProminent)
                }
                .padding()
            }
            .sheet(isPresented: $showSaveSheet) {
                if let url = foxImageURL {
                        FoxSaveSheet(imageURL: url, fact: foxFact, foxes: $foxes)
                    }
            }
            .navigationDestination(isPresented: $showCollection) {
                FoxCollection(foxes: $foxes)
            }
        }
    }
    func fetchFox() async {
        if let url = await FoxService.fetchFox() {
            foxImageURL = url
        }
    }
}
