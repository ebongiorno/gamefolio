//
//  JSONDataManager.swift
//  project-ebongiorno
//
//  Created by Emily Bongiorno on 6/23/26.
//
//  Small reusable JSON file store in the app's Documents directory.
//  Generalized to read/write any Codable value to a named file.
//

import Foundation

final class JSONDataManager {

    static let shared = JSONDataManager()

    private init() {}

    private func url(for filename: String) -> URL {
        FileManager.default
            .urls(for: .documentDirectory, in: .userDomainMask)
            .first!
            .appendingPathComponent(filename)
    }

    func save<T: Encodable>(_ value: T, to filename: String) {
        do {
            let encoder = JSONEncoder()
            encoder.outputFormatting = [.prettyPrinted]
            let data = try encoder.encode(value)
            try data.write(to: url(for: filename))
        } catch {
            print("Save failed:", error)
        }
    }

    func load<T: Decodable>(_ type: T.Type, from filename: String) -> T? {
        let fileURL = url(for: filename)
        guard FileManager.default.fileExists(atPath: fileURL.path) else { return nil }
        do {
            let data = try Data(contentsOf: fileURL)
            return try JSONDecoder().decode(T.self, from: data)
        } catch {
            print("Load failed:", error)
            return nil
        }
    }
}
