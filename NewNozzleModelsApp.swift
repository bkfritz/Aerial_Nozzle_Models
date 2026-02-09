//
//  NewNozzleModelsApp.swift
//  NewNozzleModels
//
//  Created by Bradley Fritz on 3/15/23.
//

import SwiftUI

@main
struct NewNozzleModelsApp: App {
    var body: some Scene {
        WindowGroup {
            SpeedSelectionView()
        }
    }
}


#Preview("App Root – Light") {
    SpeedSelectionView()
}

#Preview("App Root – Dark") {
    SpeedSelectionView()
        .preferredColorScheme(.dark)
}
