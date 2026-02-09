//
//  NozzleSelectionView.swift
//  NewNozzleModels
//
//  Created by Bradley Fritz on 3/15/23.
//

import SwiftUI

struct NozzleSelection: Identifiable, Hashable {
    let id = UUID()
    let nozzle: NozzleModelParameters
    let speed: SpeedModel

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
        hasher.combine(nozzle)
        hasher.combine(speed)
    }

    static func == (lhs: NozzleSelection, rhs: NozzleSelection) -> Bool {
        return lhs.id == rhs.id &&
               lhs.nozzle == rhs.nozzle &&
               lhs.speed == rhs.speed
    }
}

struct NozzleSelectionView: View {
    let selectedSpeed: SpeedModel
    @State private var searchText = ""

    var filteredNozzles: [NozzleModelParameters] {
        if searchText.isEmpty {
            return selectedSpeed.nozzles
        } else {
            return selectedSpeed.nozzles.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
        }
    }

    var body: some View {
        VStack {
            // Header
            VStack(spacing: 10) {
                Text("\(selectedSpeed.rawValue) Nozzles")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                Text("Select a nozzle for your calculation")
                    .font(.title2)
                    .foregroundColor(.secondary)
            }
            .padding(.top)

            // Nozzle List
            List(filteredNozzles) { nozzle in
                NavigationLink(value: NozzleSelection(nozzle: nozzle, speed: selectedSpeed)) {
                    NozzleRow(nozzle: nozzle)
                }
            }
            .listStyle(InsetGroupedListStyle())
            .searchable(text: $searchText, placement: .navigationBarDrawer(displayMode: .automatic))
            .navigationDestination(for: NozzleSelection.self) { selection in
                ParameterSelectionView(selectedNozzle: selection.nozzle, selectedSpeed: selection.speed)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .background(Color.appNeutralBackground)
    }
}

struct NozzleRow: View {
    let nozzle: NozzleModelParameters

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(nozzle.name)
                .font(.headline)
                .foregroundColor(.primary)

            HStack(spacing: 15) {
                VStack(alignment: .leading) {
                    Text("Orifice Sizes")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text("\(nozzle.orificeSizes.count) available")
                        .font(.subheadline)
                }

                VStack(alignment: .leading) {
                    Text("Angles")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text("\(nozzle.angles.count) available")
                        .font(.subheadline)
                }

                VStack(alignment: .leading) {
                    Text("Speed Range")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text("\(Int(nozzle.speedRange[0]))-\(Int(nozzle.speedRange[1])) mph")
                        .font(.subheadline)
                }
            }
        }
        .padding(.vertical, 8)
    }
}

struct NozzleSelectionView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack {
            NozzleSelectionView(selectedSpeed: .highSpeed)
        }
    }
}
