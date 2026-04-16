//
//  FoxService.swift
//  DailyAnimals
//
//  Created by Ryan Ferguson on 4/16/26.
//

import SwiftUI

class FoxService {
    static func fetchFox() async -> URL? {
        guard let url = URL(string: "https://randomfox.ca/floof/") else { return nil }

        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let result = try JSONDecoder().decode(FoxImage.self, from: data)
            return URL(string: result.image)
        } catch {
            print("Error fetching fox: \(error)")
        }

        return nil
    }
}
