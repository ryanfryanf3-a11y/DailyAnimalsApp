//
//  CatService.swift
//  DailyAnimals
//
//  Created by Ryan Ferguson on 4/15/26.
//

import SwiftUI

class CatService {
    static func fetchCat() async -> URL? {
        guard let url = URL(string: "https://api.thecatapi.com/v1/images/search") else { return nil }

        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let results = try JSONDecoder().decode([CatImage].self, from: data)
            if let first = results.first {
                return URL(string: first.url)
            }
        } catch {
            print("Error fetching cat: \(error)")
        }

        return nil
    }
    static func fetchFact() async -> String? {
        guard let url = URL(string: "https://catfact.ninja/fact?max_length=100") else { return nil }

        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let result = try JSONDecoder().decode(CatFact.self, from: data)
            return result.fact
        } catch {
            print("Error fetching catfact: \(error)")
        }

        return nil
    }
}

