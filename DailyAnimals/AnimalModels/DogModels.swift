//
//  DogModels.swift
//  DailyAnimals
//
//  Created by Ryan Ferguson on 4/15/26.
//

import SwiftUI

struct DogImage: Codable {
    let message: String
    let status: String
}

struct DogFact: Codable {
    let body: String
}

struct Dog: Identifiable {
    let id = UUID()
    let imageURL: URL
    var name: String
    var icon: String
    var fact: String
}

struct FactResponse: Codable {
    let data: [FactItem]
}

struct FactItem: Codable {
    let id: String
    let type: String
    let attributes: DogFact
}
