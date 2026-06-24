//
//  JSONDataManager.swift
//  project-ebongiorno
//
//  Created by Emily Bongiorno on 6/23/26.
//

import Foundation

final class JSONDataManager {

    static let shared = JSONDataManager()

    private init() {}

    private var fileURL =
        FileManager.default.urls(
            for: .documentDirectory,
            in: .userDomainMask
        ).first!
        .appendingPathComponent("data.json")

    func save(_ database: SavedDatabase) {

        do {
            let encoder = JSONEncoder()
            encoder.outputFormatting = [.prettyPrinted]
            let data = try encoder.encode(database)
            try data.write(to: fileURL)
        } catch {
            print("Save failed:", error)
        }
    }

    func load() -> SavedDatabase? {
        guard FileManager.default.fileExists(atPath: fileURL.path)
        else { return nil }

        do {
            let data = try Data(contentsOf: fileURL)
            return try JSONDecoder().decode(
                SavedDatabase.self,
                from: data
            )
        } catch {
            print("Load failed:", error)
            return nil
        }
    }
}
