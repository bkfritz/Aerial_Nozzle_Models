//
//  ParameterSelectionView.swift
//  NewNozzleModels
//
//  Created by Bradley Fritz on 3/15/23.
//

import SwiftUI

struct CalculationNavigation: Identifiable, Hashable {
    let id = UUID()
    let input: CalculationInput
    let swathWidth: Double
    let sprayRate: Double
    let selectedSpeed: SpeedModel

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
        hasher.combine(input)
        hasher.combine(swathWidth)
        hasher.combine(sprayRate)
        hasher.combine(selectedSpeed)
    }

    static func == (lhs: CalculationNavigation, rhs: CalculationNavigation) -> Bool {
        return lhs.id == rhs.id &&
               lhs.input == rhs.input &&
               lhs.swathWidth == rhs.swathWidth &&
               lhs.sprayRate == rhs.sprayRate &&
               lhs.selectedSpeed == rhs.selectedSpeed
    }
}

struct ParameterSelectionView: View {
    let selectedNozzle: NozzleModelParameters
    let selectedSpeed: SpeedModel

    @State private var selectedOrificeIndex = 0
    @State private var selectedAngleIndex = 0
    @State private var pressure: Double = 40.0
    @State private var speed: Double = 120.0
    @State private var swathWidth: Double = 60.0
    @State private var sprayRate: Double = 10.0
    @State private var hasInitializedDefaults = false
    private let speedStep: Double = 1.0
    private let pressureStep: Double = 1.0
    private let swathWidthStep: Double = 1.0
    private let sprayRateStep: Double = 1.0
    private let sprayRateRange: ClosedRange<Double> = 1...20

    var body: some View {
        VStack {
            // Header
            VStack(spacing: 10) {
                Text("Select Parameters")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                Text(selectedNozzle.name)
                    .font(.title2)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
            }
            .padding(.top)

            // Parameter Selection Form
            Form {
                Section(header: Text("Nozzle Configuration")) {
                    // Orifice Selection
                    Picker("Orifice Size", selection: $selectedOrificeIndex) {
                        ForEach(0..<selectedNozzle.orificeSizes.count, id: \.self) { index in
                            Text(String(format: "%.3f", selectedNozzle.orificeSizes[index]))
                        }
                    }

                    // Angle Selection
                    Picker(selectedNozzle.angleLabel, selection: $selectedAngleIndex) {
                        ForEach(0..<selectedNozzle.angles.count, id: \.self) { index in
                            Text(angleDisplayText(selectedNozzle.angles[index], label: selectedNozzle.angleLabel))
                        }
                    }
                }

                Section(header: Text("Application Parameters")) {
                    // Speed Slider
                    VStack(alignment: .leading) {
                        HStack {
                            Text("Air Speed")
                            Spacer()
                            TextField("", value: $speed, format: .number.precision(.fractionLength(0)))
                                .textFieldStyle(.roundedBorder)
                                .frame(width: 80)
                                .multilineTextAlignment(.trailing)
                                .keyboardType(.numberPad)
                            Text("mph")
                                .foregroundColor(.secondary)
                        }
                        Slider(value: $speed,
                               in: selectedNozzle.speedRange[0]...selectedNozzle.speedRange[1],
                               step: speedStep)
                        HStack {
                            Text("\(Int(selectedNozzle.speedRange[0])) mph")
                                .font(.caption)
                                .foregroundColor(.secondary)
                            Spacer()
                            Text("\(Int(selectedNozzle.speedRange[1])) mph")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }

                    // Pressure Slider
                    VStack(alignment: .leading) {
                        HStack {
                            Text("Pressure")
                            Spacer()
                            TextField("", value: $pressure, format: .number.precision(.fractionLength(0)))
                                .textFieldStyle(.roundedBorder)
                                .frame(width: 80)
                                .multilineTextAlignment(.trailing)
                                .keyboardType(.numberPad)
                            Text("psi")
                                .foregroundColor(.secondary)
                        }
                        Slider(value: $pressure,
                               in: selectedNozzle.pressureRange[0]...selectedNozzle.pressureRange[1],
                               step: pressureStep)
                        HStack {
                            Text("\(Int(selectedNozzle.pressureRange[0])) psi")
                                .font(.caption)
                                .foregroundColor(.secondary)
                            Spacer()
                            Text("\(Int(selectedNozzle.pressureRange[1])) psi")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }

                    // Swath Width
                    VStack(alignment: .leading) {
                        HStack {
                            Text("Swath Width")
                            Spacer()
                            TextField("", value: $swathWidth, format: .number.precision(.fractionLength(0)))
                                .textFieldStyle(.roundedBorder)
                                .frame(width: 80)
                                .multilineTextAlignment(.trailing)
                                .keyboardType(.numberPad)
                            Text("ft")
                                .foregroundColor(.secondary)
                        }
                        Slider(value: $swathWidth, in: 20...100, step: swathWidthStep)
                    }

                    // Spray Rate
                    VStack(alignment: .leading) {
                        HStack {
                            Text("Spray Rate")
                            Spacer()
                            TextField("", value: $sprayRate, format: .number.precision(.fractionLength(0)))
                                .textFieldStyle(.roundedBorder)
                                .frame(width: 80)
                                .multilineTextAlignment(.trailing)
                                .keyboardType(.numberPad)
                            Text("GPA")
                                .foregroundColor(.secondary)
                        }
                        Slider(value: $sprayRate, in: sprayRateRange, step: sprayRateStep)
                    }
                }
            }

            // Calculate Button
            NavigationLink(value: CalculationNavigation(
                input: CalculationInput(
                    selectedNozzle: selectedNozzle,
                    orifice: selectedNozzle.orificeSizes[selectedOrificeIndex],
                    pressure: pressure,
                    speed: speed,
                    angle: selectedNozzle.angles[selectedAngleIndex]
                ),
                swathWidth: swathWidth,
                sprayRate: sprayRate,
                selectedSpeed: selectedSpeed
            )) {
                Text("Calculate Results")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.appPrimary)
                    .cornerRadius(10)
                    .padding(.horizontal)
            }
            .padding(.bottom)
            .navigationDestination(for: CalculationNavigation.self) { navigation in
                SimpleResultsView(
                    input: navigation.input,
                    swathWidth: navigation.swathWidth,
                    sprayRate: navigation.sprayRate,
                    selectedSpeed: navigation.selectedSpeed
                )
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .background(Color.appNeutralBackground)
        .onAppear {
            guard !hasInitializedDefaults else { return }
            hasInitializedDefaults = true

            speed = (selectedNozzle.speedRange[0] + selectedNozzle.speedRange[1]) / 2
            pressure = (selectedNozzle.pressureRange[0] + selectedNozzle.pressureRange[1]) / 2
            swathWidth = (20 + 100) / 2
            let sprayMidpoint = (sprayRateRange.lowerBound + sprayRateRange.upperBound) / 2
            let sprayRoundedToTen = (sprayMidpoint / 10).rounded() * 10
            sprayRate = normalized(sprayRoundedToTen, in: sprayRateRange, step: sprayRateStep)
        }
        .onChange(of: speed) { _, newValue in
            let range = selectedNozzle.speedRange[0]...selectedNozzle.speedRange[1]
            let adjusted = normalized(newValue, in: range, step: speedStep)
            if adjusted != newValue {
                speed = adjusted
            }
        }
        .onChange(of: pressure) { _, newValue in
            let range = selectedNozzle.pressureRange[0]...selectedNozzle.pressureRange[1]
            let adjusted = normalized(newValue, in: range, step: pressureStep)
            if adjusted != newValue {
                pressure = adjusted
            }
        }
        .onChange(of: swathWidth) { _, newValue in
            let adjusted = normalized(newValue, in: 20...100, step: swathWidthStep)
            if adjusted != newValue {
                swathWidth = adjusted
            }
        }
        .onChange(of: sprayRate) { _, newValue in
            let adjusted = normalized(newValue, in: sprayRateRange, step: sprayRateStep)
            if adjusted != newValue {
                sprayRate = adjusted
            }
        }
    }

    private func normalized(_ value: Double, in range: ClosedRange<Double>, step: Double) -> Double {
        let clamped = min(max(value, range.lowerBound), range.upperBound)
        let stepped = (clamped / step).rounded() * step
        return min(max(stepped, range.lowerBound), range.upperBound)
    }

    private func angleDisplayText(_ value: Double, label: String) -> String {
        if label.lowercased().contains("restrictor") {
            return String(format: "%.3f", value)
        }
        return "\(Int(value))°"
    }
}

struct ParameterSelectionView_Previews: PreviewProvider {
    private static let previewNozzle = NozzleModelParameters(
        name: "Preview Nozzle",
        orificeSizes: [4, 6, 8],
        angles: [0, 15, 30, 45],
        angleLabel: "Spray Angle",
        adjustmentFactors: [12, 8, 150, 30, 60, 30, 45, 45],
        speedRange: [120, 180],
        pressureRange: [30, 90],
        dv10Coefficients: [87.49, 14.5, -28.45, 6.28, -49.25, -6.11, 3.31, 1.91, -4.55, 14.6, -6.12, -4.82, 4.82, 0.92, 15.67],
        dv50Coefficients: [217.38, 34.12, -62.21, 12.2, -104.96, -16.7, 8.98, 1.53, -17.7, 35.77, -20.73, -6.34, 13.25, 1.25, 28.40],
        dv90Coefficients: [382.35, 85.55, -115.93, 26, -213.82, -28.03, 15.42, 0.5, -52.48, 67.03, -43.6, -6.36, 27.83, 5.18, 63.43],
        v100Coefficients: [12.82, -3.44, 6.01, 0.49, 11.76, -0.58, -0.51, 0.03, -2.46, 2.87, 1.85, 1.83, 0.09, -0.31, 2.93],
        v200Coefficients: [44.24, -6.68, 12.77, -0.66, 26.16, 0.35, -0.1, -2.26, -2.1, 1.03, 3.86, 2.86, -0.43, -1.03, 3.01],
        flowRateCoefficientA: [0.06636, 0.095, 0.124635],
        flowRateCoefficientB: [0.48843, 0.4987, 0.50334]
    )

    static var previews: some View {
        NavigationStack {
            ParameterSelectionView(
                selectedNozzle: highSpeedDataArray.first ?? previewNozzle,
                selectedSpeed: .highSpeed
            )
        }
    }
}
