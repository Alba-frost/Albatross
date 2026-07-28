//
//  HomePage.swift
//  Albatross
//
//  Created by A Avinash Chidambaram on 26/07/26.
//

import SwiftUI

struct HomePage: View {
    let directoryURL: URL
    @State private var selection: URL?
    @StateObject private var fileIndexer = FileIndexer()
    @EnvironmentObject var locationsStore: LocationsStore

    private var sidebarItems: [(name: String, url: URL, icon: String)] {
        var items: [(name: String, url: URL, icon: String)] = [
            (directoryURL.lastPathComponent, directoryURL, "folder.badge.gearshape")
        ]
        for location in locationsStore.locations where location.url != directoryURL {
            items.append((location.name, location.url, "folder"))
        }
        return items
    }

    var body: some View {
        NavigationSplitView {
            List(sidebarItems, id: \.url, selection: $selection) { item in
                Label(item.name, systemImage: item.icon).tag(item.url)
            }
            .navigationTitle("Albatross")
        } detail: {
            if let selection {
                NavigationStack {
                    FolderView(folderURL: selection, indexRoot: selection, fileIndexer: fileIndexer)
                        .navigationDestination(for: FileItem.self) { child in
                            FolderView(folderURL: child.url, indexRoot: selection, fileIndexer: fileIndexer)
                        }
                }
                .id(selection) // force a fresh view/StateObject when the sidebar selection changes
            } else {
                ContentUnavailableView("Select a location", systemImage: "folder")
            }
        }
        .onAppear {
            if selection == nil { selection = directoryURL }
        }
        .onChange(of: selection) { _, newValue in
            if let newValue { fileIndexer.ensureIndexed(root: newValue) }
        }
        .task {
            fileIndexer.ensureIndexed(root: directoryURL)
        }
    }
}
