//
//  SavedResultDetailView.swift
//  ARS Nozzle Models
//
//  Created by Codex on 2/4/26.
//

import SwiftUI

struct SavedResultDetailView: View {
    let result: SavedResult

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                headerSection
                inputsSection
                resultsSection
            }
            .padding(.bottom, 30)
        }
        .navigationTitle(result.name)
        .navigationBarTitleDisplayMode(.inline)
        .background(Color.appNeutralBackground)
    }

    private var headerSection: some View {
        VStack(spacing: 6) {
            Text(result.nozzleName)
                .font(.title2)
                .fontWeight(.semibold)
            Text(result.speedModel)
                .foregroundColor(.secondary)
            Text(result.createdAt, style: .date)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding(.top)
    }

    private var inputsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Input Parameters")
                .font(.headline)

            DetailRow(label: "Orifice", value: String(format: "%.3f", result.orifice))
            DetailRow(label: "Angle", value: angleValueText())
            DetailRow(label: "Pressure", value: "\(Int(result.pressure)) psi")
            DetailRow(label: "Speed", value: "\(Int(result.speed)) mph")
            DetailRow(label: "Swath Width", value: "\(Int(result.swathWidth)) ft")
            DetailRow(label: "Spray Rate", value: "\(Int(result.sprayRate)) GPA")
        }
        .padding()
        .background(Color.appNeutralBackground.opacity(0.7))
        .cornerRadius(10)
        .padding(.horizontal)
    }

    private var resultsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Results")
                .font(.headline)

            DetailRow(label: "DV0.1 (μm)", value: "\(Int(result.dv10))")
            DetailRow(label: "DV0.5 (μm)", value: "\(Int(result.dv50))")
            DetailRow(label: "DV0.9 (μm)", value: "\(Int(result.dv90))")
            DetailRow(label: "% < 100 μm", value: String(format: "%.2f", result.v100))
            DetailRow(label: "% < 200 μm", value: String(format: "%.2f", result.v200))
            DetailRow(label: "Size Class", value: result.sizeClass)
            DetailRow(label: "Nozzle Flow Rate", value: String(format: "%.2f GPM", result.nozzleFlowrate))
            DetailRow(label: "System Flow Rate", value: String(format: "%.2f GPM", result.systemFlowrate))
            DetailRow(label: "Nozzles Needed", value: "\(result.numberNozzlesNeeded)")
        }
        .padding()
        .background(Color.appNeutralBackground.opacity(0.7))
        .cornerRadius(10)
        .padding(.horizontal)
    }

    private func angleValueText() -> String {
        if result.nozzleName.lowercased().contains("accuflow") {
            return String(format: "%.3f", result.angle)
        }
        return "\(Int(result.angle))°"
    }
}

private struct DetailRow: View {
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
