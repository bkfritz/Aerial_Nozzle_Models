//
//  SavedResultsStore.swift
//  ARS Nozzle Models
//
//  Created by Codex on 2/4/26.
//

import Foundation
import SwiftUI

struct SavedResult: Identifiable, Codable, Hashable {
    let id: UUID
    let name: String
    let createdAt: Date
    let nozzleName: String
    let speedModel: String

    let orifice: Double
    let angle: Double
    let pressure: Double
    let speed: Double
    let swathWidth: Double
    let sprayRate: Double

    let dv10: Double
    let dv50: Double
    let dv90: Double
    let v100: Double
    let v200: Double
    let sizeClass: String
    let nozzleFlowrate: Double
    let systemFlowrate: Double
    let numberNozzlesNeeded: Int

    init(
        id: UUID = UUID(),
        name: String,
        createdAt: Date = Date(),
        nozzleName: String,
        speedModel: String,
        orifice: Double,
        angle: Double,
        pressure: Double,
        speed: Double,
        swathWidth: Double,
        sprayRate: Double,
        dv10: Double,
        dv50: Double,
        dv90: Double,
        v100: Double,
        v200: Double,
        sizeClass: String,
        nozzleFlowrate: Double,
        systemFlowrate: Double,
        numberNozzlesNeeded: Int
    ) {
        self.id = id
        self.name = name
        self.createdAt = createdAt
        self.nozzleName = nozzleName
        self.speedModel = speedModel
        self.orifice = orifice
        self.angle = angle
        self.pressure = pressure
        self.speed = speed
        self.swathWidth = swathWidth
        self.sprayRate = sprayRate
        self.dv10 = dv10
        self.dv50 = dv50
        self.dv90 = dv90
        self.v100 = v100
        self.v200 = v200
        self.sizeClass = sizeClass
        self.nozzleFlowrate = nozzleFlowrate
        self.systemFlowrate = systemFlowrate
        self.numberNozzlesNeeded = numberNozzlesNeeded
    }
}

@MainActor
final class SavedResultsStore: ObservableObject {
    @Published private(set) var results: [SavedResult] = []

    static let shared = SavedResultsStore()

    private let fileURL: URL
    private let encoder: JSONEncoder
    private let decoder: JSONDecoder

    init(fileURL: URL? = nil) {
        let documentDirectory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        self.fileURL = fileURL ?? documentDirectory.appendingPathComponent("saved-results.json")
        self.encoder = JSONEncoder()
        self.encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        self.encoder.dateEncodingStrategy = .iso8601
        self.decoder = JSONDecoder()
        self.decoder.dateDecodingStrategy = .iso8601

        load()
    }

    func add(_ result: SavedResult) {
        results.insert(result, at: 0)
        save()
    }

    func remove(_ result: SavedResult) {
        results.removeAll { $0.id == result.id }
        save()
    }

    func remove(at offsets: IndexSet) {
        results.remove(atOffsets: offsets)
        save()
    }

    private func load() {
        guard FileManager.default.fileExists(atPath: fileURL.path) else {
            results = []
            return
        }

        do {
            let data = try Data(contentsOf: fileURL)
            results = try decoder.decode([SavedResult].self, from: data)
        } catch {
            results = []
        }
    }

    private func save() {
        do {
            let data = try encoder.encode(results)
            try data.write(to: fileURL, options: [.atomic])
        } catch {
            // keep in-memory copy if save fails
        }
    }
}
