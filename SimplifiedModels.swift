//
//  SimplifiedModels.swift
//  NewNozzleModels
//
//  Created by Bradley Fritz on 3/15/23.
//

import Foundation
import SwiftUI

enum SpeedModel: String, CaseIterable, Identifiable, Hashable {
    case highSpeed = "High Speed"
    case lowSpeed = "Low Speed"

    var id: String { self.rawValue }

    init?(from rawValue: String) {
        self.init(rawValue: rawValue)
    }

    var nozzles: [NozzleModelParameters] {
        switch self {
        case .highSpeed:
            return highSpeedDataArray
        case .lowSpeed:
            return lowSpeedDataArray
        }
    }
}

struct CalculationInput: Hashable {
    var selectedNozzle: NozzleModelParameters?
    var orifice: Double = 0.0
    var pressure: Double = 40.0
    var speed: Double = 120.0
    var angle: Double = 0.0

    func hash(into hasher: inout Hasher) {
        hasher.combine(selectedNozzle)
        hasher.combine(orifice)
        hasher.combine(pressure)
        hasher.combine(speed)
        hasher.combine(angle)
    }

    static func == (lhs: CalculationInput, rhs: CalculationInput) -> Bool {
        return lhs.selectedNozzle == rhs.selectedNozzle &&
               lhs.orifice == rhs.orifice &&
               lhs.pressure == rhs.pressure &&
               lhs.speed == rhs.speed &&
               lhs.angle == rhs.angle
    }
}

struct CalculationResult {
    var dv10: Double = 0.0
    var dv50: Double = 0.0
    var dv90: Double = 0.0
    var v100: Double = 0.0
    var v200: Double = 0.0
    var sizeClass: String = ""
    var nozzleFlowrate: Double = 0.0
    var systemFlowrate: Double = 0.0
    var numberNozzlesNeeded: Int = 0
}
