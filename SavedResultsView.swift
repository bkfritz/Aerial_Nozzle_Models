//
//  SavedResultsView.swift
//  ARS Nozzle Models
//
//  Created by Codex on 2/4/26.
//

import SwiftUI

struct SavedResultsView: View {
    @StateObject private var store = SavedResultsStore.shared

    var body: some View {
        List {
            if store.results.isEmpty {
                ContentUnavailableView("No Saved Results", systemImage: "tray", description: Text("Save results to view them here."))
            } else {
                ForEach(store.results) { result in
                    NavigationLink(destination: SavedResultDetailView(result: result)) {
                        VStack(alignment: .leading, spacing: 6) {
                            Text(result.name)
                                .font(.headline)
                            Text("\(result.nozzleName) • \(result.speedModel)")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                            Text(result.createdAt, style: .date)
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                }
                .onDelete(perform: store.remove)
            }
        }
        .navigationTitle("Saved Results")
    }
}
