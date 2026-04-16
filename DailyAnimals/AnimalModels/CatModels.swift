//
//  CatModels.swift
//  DailyAnimals
//
//  Created by Ryan Ferguson on 4/15/26.
//

import SwiftUI

struct CatImage: Codable {
    let id: String
    let url: String
    let width: Int
    let height: Int
}

struct CatFact: Codable {
    let fact: String
    let length: Int
}

struct Cat: Identifiable {
    let id = UUID()
    let imageURL: URL
    var name: String
    var icon: String
    var fact: String
}
