//
//  SpeedSelectionView.swift
//  NewNozzleModels
//
//  Created by Bradley Fritz on 3/15/23.
//

import SwiftUI

struct SpeedSelectionView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 30) {
                Text("Nozzle Model Calculator")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
                    .padding(.top, 50)

                Text("Select the speed model for your application")
                    .font(.title2)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)

                Spacer()

                VStack(spacing: 20) {
                    ForEach(SpeedModel.allCases) { speed in
                        NavigationLink(value: speed) {
                            SpeedButton(speed: speed)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }

                DisclosureGroup("Research Publications") {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("These models are based on the results from the research documented by the following publications:")
                            .font(.footnote)
                            .foregroundColor(.secondary)
                            .fixedSize(horizontal: false, vertical: true)

                        Text("Fritz, B. K. and Hoffmann, W. C.   Update to the USDA ARS fixed wing spray nozzle models.  Trans. ASABE 58(2):281-295.  2015.")
                            .font(.footnote)
                            .foregroundColor(.secondary)
                            .fixedSize(horizontal: false, vertical: true)

                        Text("Fritz, B. K. and Hoffmann, W. C.  Developing the USDA ARS spray nozzle models for rotary wing applications.  Appl. Engr. Agric.  33(5):631-640.  2017.")
                            .font(.footnote)
                            .foregroundColor(.secondary)
                            .fixedSize(horizontal: false, vertical: true)

                        Text("Fritz, B. K.  Straight-stream nozzle models to support aerial applications.  Pesticide Formulation and Delivery Systems:  42nd Volume, Building the Future of Agrochemicals for 2030 and Beyond. Krista Turpin, ed.  J. ASTM Int.  2024.")
                            .font(.footnote)
                            .foregroundColor(.secondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .padding(.top, 4)
                }
                .padding(.horizontal)
                .tint(.appPrimary)

                Spacer()
            }
            .padding()
            .background(Color.appNeutralBackground)
            .navigationDestination(for: SpeedModel.self) { speed in
                NozzleSelectionView(selectedSpeed: speed)
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    NavigationLink("Saved Results") {
                        SavedResultsView()
                    }
                }
            }
        }
    }
}

struct SpeedButton: View {
    let speed: SpeedModel

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 15)
                .fill(Color.appSecondary.opacity(0.15))
                .frame(height: 120)

            VStack(spacing: 10) {
                Text(speed.rawValue)
                    .font(.title)
                    .fontWeight(.semibold)
                    .foregroundColor(.primary)

                Text(speed == .highSpeed ?
                     "120-180 mph applications" :
                     "50-120 mph applications")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        }
        .padding(.horizontal)
    }
}

struct SpeedSelectionView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack {
            SpeedSelectionView()
        }
    }
}
