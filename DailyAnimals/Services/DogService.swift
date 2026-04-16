//
//  DogService.swift
//  DailyAnimals
//
//  Created by Ryan Ferguson on 4/15/26.
//

import SwiftUI

class DogService {
    static func fetchDog() async -> URL? {
        guard let url = URL(string: "https://dog.ceo/api/breeds/image/random") else { return nil }

        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let result = try JSONDecoder().decode(DogImage.self, from: data)
            return URL(string: result.message)
        } catch {
            print("Error fetching dog: \(error)")
        }

        return nil
    }
    static func fetchFact() async -> String? {
        guard let url = URL(string: "https://dogapi.dog/api/v2/facts?limit=1") else { return nil }

        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let result = try JSONDecoder().decode(FactResponse.self, from: data)
            return result.data.first?.attributes.body
        } catch {
            print("Error fetching dogfact: \(error)")
        }

        return nil
    }
}
