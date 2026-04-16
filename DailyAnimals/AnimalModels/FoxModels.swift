//
//  FoxModels.swift
//  DailyAnimals
//
//  Created by Ryan Ferguson on 4/16/26.
//

import SwiftUI

struct FoxImage: Codable {
    let image: String
    let link: String
}

struct FoxFact: Codable {
    let fact: String
    let length: Int
}

struct Fox: Identifiable {
    let id = UUID()
    let imageURL: URL
    var name: String
    var icon: String
    var fact: String
}
