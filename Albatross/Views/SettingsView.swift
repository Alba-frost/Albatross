//
//  SettingsView.swift
//  Albatross
//
//  Created by Diptayan Jash on 29/07/26.
//

import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var locationsStore: LocationsStore
    @State private var isPickingFolder = false

    var body: some View {
        Form {
            Section {
                if locationsStore.locations.isEmpty {
                    Text("No extra locations added.")
                        .foregroundStyle(.secondary)
                } else {
                    ForEach(locationsStore.locations) { location in
                        HStack {
                            Image(systemName: "folder")
                            Text(location.name)
                            Spacer()
                            Text(location.url.path)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                                .lineLimit(1)
                                .truncationMode(.head)
                            Button {
                                locationsStore.removeLocation(location)
                            } label: {
                                Image(systemName: "minus.circle")
                            }
                            .buttonStyle(.plain)
                            .foregroundStyle(.secondary)
                        }
                    }
                }
                Button {
                    isPickingFolder = true
                } label: {
                    Label("Add Folder…", systemImage: "plus")
                }
            } header: {
                Text("Locations")
            } footer: {
                Text("Folders added here appear in Albatross's sidebar alongside the initially picked root folder.")
            }
        }
        .formStyle(.grouped)
        .frame(width: 480, height: 320)
        .fileImporter(isPresented: $isPickingFolder, allowedContentTypes: [.folder]) { result in
            if case .success(let url) = result {
                locationsStore.addLocation(url: url)
            }
        }
    }
}
