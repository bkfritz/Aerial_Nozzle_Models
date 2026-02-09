//
//  NozzleModelStore.swift
//  ARS Nozzle Models
//
//  Created by Codex on 2/2/26.
//

import Foundation

struct NozzleModelsPayload: Codable {
    let highSpeed: [NozzleModelParameters]
    let lowSpeed: [NozzleModelParameters]
}

struct NozzleModelStore {
    static let shared = NozzleModelStore()

    let highSpeed: [NozzleModelParameters]
    let lowSpeed: [NozzleModelParameters]

    init(bundle: Bundle = NozzleModelStore.resourceBundle) {
        guard let payload = NozzleModelStore.loadPayload(from: bundle) else {
            assertionFailure("Failed to load NozzleModels.json from bundle.")
            self.highSpeed = []
            self.lowSpeed = []
            return
        }

        self.highSpeed = payload.highSpeed
        self.lowSpeed = payload.lowSpeed
    }

    private static var resourceBundle: Bundle {
        #if SWIFT_PACKAGE
        return Bundle.module
        #else
        return Bundle(for: NozzleModelResourceLocator.self)
        #endif
    }

    private static func loadPayload(from bundle: Bundle) -> NozzleModelsPayload? {
        guard let url = bundle.url(forResource: "NozzleModels", withExtension: "json") else {
            return nil
        }

        do {
            let data = try Data(contentsOf: url)
            return try JSONDecoder().decode(NozzleModelsPayload.self, from: data)
        } catch {
            return nil
        }
    }
}

private final class NozzleModelResourceLocator {}
