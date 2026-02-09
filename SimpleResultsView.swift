//
//  SimpleResultsView.swift
//  NewNozzleModels
//
//  Created by Bradley Fritz on 3/15/23.
//

import SwiftUI

struct SimpleResultsView: View {
    let input: CalculationInput
    let swathWidth: Double
    let sprayRate: Double
    let selectedSpeed: SpeedModel

    @State private var result: CalculationResult?
    @State private var errorMessage: String?
    @State private var isShowingError = false
    @State private var isShowingShareFallback = false
    @State private var isShowingSavePrompt = false
    @State private var saveName = ""
    @StateObject private var store = SavedResultsStore.shared

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Header
                VStack(spacing: 10) {
                    Text("Calculation Results")
                        .font(.largeTitle)
                        .fontWeight(.bold)

                    Text(input.selectedNozzle?.name ?? "")
                        .font(.title2)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                }
                .padding(.top)

                if let result = result {
                    // Input Parameters Summary
                    VStack(alignment: .leading, spacing: 15) {
                        Text("Input Parameters")
                            .font(.title2)
                            .fontWeight(.semibold)

                        ParameterRow(label: "Orifice", value: String(format: "%.3f", input.orifice))
                        ParameterRow(
                            label: input.selectedNozzle?.angleLabel ?? "Angle",
                            value: angleValueText()
                        )
                        ParameterRow(label: "Pressure", value: "\(Int(input.pressure)) psi")
                        ParameterRow(label: "Speed", value: "\(Int(input.speed)) mph")
                        ParameterRow(label: "Swath Width", value: "\(Int(swathWidth)) ft")
                        ParameterRow(label: "Spray Rate", value: "\(Int(sprayRate)) GPA")
                    }
                    .padding()
                    .background(Color.appNeutralBackground.opacity(0.7))
                    .cornerRadius(10)
                    .padding(.horizontal)

                    // Droplet Size Results
                    VStack(alignment: .leading, spacing: 15) {
                        Text("Droplet Size Results")
                            .font(.title2)
                            .fontWeight(.semibold)

                        ResultRow(label: "DV0.1 (microns)", value: roundedIntText(result.dv10))
                        ResultRow(label: "DV0.5 (microns)", value: roundedIntText(result.dv50))
                        ResultRow(label: "DV0.9 (microns)", value: roundedIntText(result.dv90))
                        ResultRow(label: "% < 100 μm", value: roundedTwoDecimalText(result.v100))
                        ResultRow(label: "% < 200 μm", value: roundedTwoDecimalText(result.v200))
                        ResultRow(label: "Size Class", value: result.sizeClass)
                    }
                    .padding()
                    .background(Color.appNeutralBackground.opacity(0.7))
                    .cornerRadius(10)
                    .padding(.horizontal)

                    // Flow Rate Results
                    VStack(alignment: .leading, spacing: 15) {
                        Text("Flow Rate Results")
                            .font(.title2)
                            .fontWeight(.semibold)

                        ResultRow(label: "Nozzle Flow Rate", value: String(format: "%.2f", result.nozzleFlowrate) + " GPM")
                        ResultRow(label: "System Flow Rate", value: String(format: "%.2f", result.systemFlowrate) + " GPM")
                        ResultRow(label: "Nozzles Needed", value: "\(result.numberNozzlesNeeded)")

                        Text("DISCLAIMER: Nozzle flowrates and numbers needed are provided for informational purposes only, are not garaunteed accurate, and do not imply swath uniformity or coverage.  Applicators are encouraged to attend an Operation S.A.F.E. Clinic.")
                            .font(.footnote)
                            .foregroundColor(.secondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .padding()
                    .background(Color.appNeutralBackground.opacity(0.7))
                    .cornerRadius(10)
                    .padding(.horizontal)
                } else if let errorMessage = errorMessage {
                    VStack(spacing: 12) {
                        Text("Unable to Calculate")
                            .font(.title2)
                            .fontWeight(.semibold)
                        Text(errorMessage)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.top, 50)
                } else {
                    ProgressView("Calculating...")
                        .scaleEffect(1.5)
                        .padding(.top, 50)
                }

                if result != nil {
                    Button(action: shareResults) {
                        Text("Share Results")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.appPrimary)
                            .cornerRadius(10)
                            .padding(.horizontal)
                    }
                    .padding(.top, 10)

                    Button(action: { isShowingSavePrompt = true }) {
                        Text("Save Results")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.appSecondary)
                            .cornerRadius(10)
                            .padding(.horizontal)
                    }
                    .padding(.top, 6)
                }
            }
            .padding(.bottom, 30)
        }
        .navigationBarTitleDisplayMode(.inline)
        .background(Color.appNeutralBackground)
        .onAppear {
            calculateResults()
        }
        .alert("Calculation Error", isPresented: $isShowingError, presenting: errorMessage) { _ in
            Button("OK", role: .cancel) {}
        } message: { message in
            Text(message)
        }
        .alert("Save Results", isPresented: $isShowingSavePrompt) {
            TextField("Name", text: $saveName)
            Button("Cancel", role: .cancel) {}
            Button("Save") {
                saveResult()
            }
            .disabled(saveName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
        } message: {
            Text("Enter a name for this result.")
        }
        .alert("Copied", isPresented: $isShowingShareFallback) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("Mail isn’t configured. The message was copied to your clipboard.")
        }
    }

    private func calculateResults() {
        errorMessage = nil
        isShowingError = false

        guard let nozzle = input.selectedNozzle else {
            setError("No nozzle data was provided for this calculation.")
            return
        }

        // Find the index of the selected orifice
        guard let orificeIndex = nozzle.orificeSizes.firstIndex(of: input.orifice) else {
            setError("The selected orifice size was not found in the nozzle model.")
            return
        }

        // Find the index of the selected angle
        guard let angleIndex = nozzle.angles.firstIndex(of: input.angle) else {
            setError("The selected spray angle was not found in the nozzle model.")
            return
        }

        // Create a temporary ModelResults for calculation
        let tempNozzleItem = NozzleItem(
            name: nozzle.name,
            orifice: input.orifice,
            angle: Int(input.angle),
            adjustmentFactors: nozzle.adjustmentFactors,
            dv10Coefficients: nozzle.dv10Coefficients,
            dv50Coefficients: nozzle.dv50Coefficients,
            dv90Coefficients: nozzle.dv90Coefficients,
            dv10: 0, dv50: 0, dv90: 0,
            v100Coefficients: nozzle.v100Coefficients,
            v200Coefficients: nozzle.v200Coefficients,
            v100: 0, v200: 0,
            flowrateCoefficientA: nozzle.flowRateCoefficientA[orificeIndex],
            flowrateCoefficientB: nozzle.flowRateCoefficientB[orificeIndex],
            nozzleFlowrate: 0,
            numberNozzlesNeeded: 0,
            selectedOrificeIndex: orificeIndex,
            selectedAngleIndex: angleIndex,
            selectedNozzleIndex: 0
        )

        var tempModelResults = ModelResults(
            setup: "Simple Calculation",
            model: selectedSpeed.rawValue,
            nozzleItem: tempNozzleItem,
            nozzleItem2: tempNozzleItem, // Not used in simple calculation
            isSecondNozzle: false,
            pressure: input.pressure,
            speed: input.speed,
            sizeClass: "",
            swathWidth: swathWidth,
            sprayRate: sprayRate,
            theme: .periwinkle,
            dv10: 0, dv50: 0, dv90: 0, v100: 0, v200: 0,
            systemFlowrate: 0
        )

        // Calculate DSD
        tempModelResults.calcDSD(from: tempModelResults.data)

        // Create result
        result = CalculationResult(
            dv10: tempModelResults.dv10,
            dv50: tempModelResults.dv50,
            dv90: tempModelResults.dv90,
            v100: tempModelResults.v100,
            v200: tempModelResults.v200,
            sizeClass: tempModelResults.sizeClass,
            nozzleFlowrate: tempModelResults.nozzleItem.nozzleFlowrate,
            systemFlowrate: tempModelResults.systemFlowrate,
            numberNozzlesNeeded: tempModelResults.nozzleItem.numberNozzlesNeeded
        )
    }

    private func setError(_ message: String) {
        errorMessage = message
        isShowingError = true
    }

    private func shareResults() {
        guard let result = result else { return }

        let nozzleName = input.selectedNozzle?.name ?? "Unknown Nozzle"
        let subject = "Nozzle Model Results"
        let body = """
Nozzle Model Results

Nozzle: \(nozzleName)
Model: \(selectedSpeed.rawValue)

Inputs
- Orifice: \(String(format: "%.3f", input.orifice))
- Angle: \(Int(input.angle))°
- Pressure: \(Int(input.pressure)) psi
- Speed: \(Int(input.speed)) mph
- Swath Width: \(Int(swathWidth)) ft
- Spray Rate: \(Int(sprayRate)) GPA

Results
- DV0.1: \(Int(result.dv10)) μm
- DV0.5: \(Int(result.dv50)) μm
- DV0.9: \(Int(result.dv90)) μm
- Size Class: \(result.sizeClass)
- % < 100 μm: \(Int(result.v100))
- % < 200 μm: \(Int(result.v200))
- Nozzle Flow Rate: \(String(format: "%.2f", result.nozzleFlowrate)) GPM
- System Flow Rate: \(String(format: "%.2f", result.systemFlowrate)) GPM
- Nozzles Needed: \(result.numberNozzlesNeeded)

DISCLAIMER: Nozzle flowrates and numbers needed are provided for informational purposes only are not garaunteed accurate and do not imply swath uniformity or coverage. Applicators are encouraged to attend an Operation S.A.F.E. Clinic.
"""

        let subjectEncoded = subject.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        let bodyEncoded = body.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        let mailtoString = "mailto:?subject=\(subjectEncoded)&body=\(bodyEncoded)"

        if let url = URL(string: mailtoString), UIApplication.shared.canOpenURL(url) {
            UIApplication.shared.open(url)
        } else {
            UIPasteboard.general.string = body
            isShowingShareFallback = true
        }
    }

    private func saveResult() {
        guard let result = result else { return }
        let trimmedName = saveName.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedName.isEmpty else { return }

        let nozzleName = input.selectedNozzle?.name ?? "Unknown Nozzle"
        let saved = SavedResult(
            name: trimmedName,
            nozzleName: nozzleName,
            speedModel: selectedSpeed.rawValue,
            orifice: input.orifice,
            angle: input.angle,
            pressure: input.pressure,
            speed: input.speed,
            swathWidth: swathWidth,
            sprayRate: sprayRate,
            dv10: result.dv10,
            dv50: result.dv50,
            dv90: result.dv90,
            v100: result.v100,
            v200: result.v200,
            sizeClass: result.sizeClass,
            nozzleFlowrate: result.nozzleFlowrate,
            systemFlowrate: result.systemFlowrate,
            numberNozzlesNeeded: result.numberNozzlesNeeded
        )
        store.add(saved)
        saveName = ""
    }

    private func angleValueText() -> String {
        guard let nozzle = input.selectedNozzle else {
            return "\(Int(input.angle))°"
        }

        if nozzle.angleLabel.lowercased().contains("restrictor") {
            return String(format: "%.3f", input.angle)
        }

        return "\(Int(input.angle))°"
    }

    private func roundedIntText(_ value: Double) -> String {
        let rounded = Int(value.rounded())
        return "\(rounded)"
    }

    private func roundedTwoDecimalText(_ value: Double) -> String {
        String(format: "%.2f", value)
    }
}

struct ParameterRow: View {
    let label: String
    let value: String

    var body: some View {
        HStack {
            Text(label)
                .foregroundColor(.secondary)
            Spacer()
            Text(value)
                .fontWeight(.medium)
        }
    }
}

struct ResultRow: View {
    let label: String
    let value: String

    var body: some View {
        HStack {
            Text(label)
                .foregroundColor(.secondary)
            Spacer()
            Text(value)
                .fontWeight(.semibold)
                .foregroundColor(.appPrimary)
        }
    }
}

struct SimpleResultsView_Previews: PreviewProvider {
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

    static var input = CalculationInput(
        selectedNozzle: highSpeedDataArray.first ?? previewNozzle,
        orifice: 4.0,
        pressure: 40.0,
        speed: 120.0,
        angle: 30.0
    )

    static var previews: some View {
        NavigationStack {
            SimpleResultsView(input: input, swathWidth: 60.0, sprayRate: 10.0, selectedSpeed: .highSpeed)
        }
    }
}
