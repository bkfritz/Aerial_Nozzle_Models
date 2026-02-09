/*
See LICENSE folder for this sample’s licensing information.
*/


import SwiftUI

extension Color {
    static let appPrimary = Color(hex: 0x2F6FB2)
    static let appSecondary = Color(hex: 0x5FA6D8)
    static let appNeutralBackground = Color(hex: 0xF2F5F7)

    init(hex: UInt32, alpha: Double = 1.0) {
        let red = Double((hex & 0xFF0000) >> 16) / 255.0
        let green = Double((hex & 0x00FF00) >> 8) / 255.0
        let blue = Double(hex & 0x0000FF) / 255.0
        self.init(.sRGB, red: red, green: green, blue: blue, opacity: alpha)
    }
}

enum Theme: String, CaseIterable, Identifiable, Codable {
    case indigo
    case magenta
    case navy
    case orange
    case oxblood
    case periwinkle
    case poppy
    case purple
    case sky
    case tan
    case teal
    case yellow
    
    var accentColor: Color {
        switch self {
        case .orange, .periwinkle, .poppy, .sky, .tan, .teal, .yellow: return .black
        case .indigo, .magenta, .navy, .oxblood, .purple: return .white
        }
    }
    var mainColor: Color {
        Color(rawValue)
    }
    
    var name: String {
        rawValue.capitalized
    }
    
    var id: String {
        name
    }
}
