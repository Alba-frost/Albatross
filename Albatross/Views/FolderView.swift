//
//  FolderView.swift
//  Albatross
//
//  Created by Diptayan Jash on 29/07/26.
//

import SwiftUI

private enum SortKey {
    case name, date, size
}

struct FolderView: View {
    let folderURL: URL
    let indexRoot: URL
    @ObservedObject var fileIndexer: FileIndexer
    @StateObject private var vm: FileBrowserViewModel
    @State private var sortKey: SortKey = .name

    init(folderURL: URL, indexRoot: URL, fileIndexer: FileIndexer) {
        self.folderURL = folderURL
        self.indexRoot = indexRoot
        self.fileIndexer = fileIndexer
        _vm = StateObject(wrappedValue: FileBrowserFactory.createFileBrowsingViewModel(rootURL: folderURL, indexRoot: indexRoot, fileIndexer: fileIndexer))
    }

    private var sortedItems: [FileItem] {
        switch sortKey {
        case .name: vm.currentFileItems.sorted { $0.name.localizedStandardCompare($1.name) == .orderedAscending }
        case .date: vm.currentFileItems.sorted { ($0.dateLastModified ?? .distantPast) > ($1.dateLastModified ?? .distantPast) }
        case .size: vm.currentFileItems.sorted { $0.fileSize > $1.fileSize }
        }
    }

    private func locationSubtitle(for item: FileItem) -> String? {
        guard !vm.searchText.isEmpty else { return nil }
        let parent = item.url.deletingLastPathComponent()
        guard parent.path != folderURL.path else { return nil } // direct child, name is enough
        let folderPath = folderURL.path.hasSuffix("/") ? folderURL.path : folderURL.path + "/"
        if parent.path.hasPrefix(folderPath) {
            return String(parent.path.dropFirst(folderPath.count))
        }
        return parent.lastPathComponent
    }

    var body: some View {
        Group {
            if vm.isLoading {
                ProgressView("Loading…")
            } else if vm.currentFileItems.isEmpty {
                ContentUnavailableView(
                    vm.searchText.isEmpty ? "Empty Folder" : "No Results",
                    systemImage: vm.searchText.isEmpty ? "folder" : "magnifyingglass"
                )
            } else {
                List(sortedItems) { item in
                    if item.isDirectory {
                        NavigationLink(value: item) { FileRow(item: item, locationSubtitle: locationSubtitle(for: item)) }
                            .contextMenu { contextMenuItems(for: item) }
                    } else {
                        FileRow(item: item, locationSubtitle: locationSubtitle(for: item))
                            .contentShape(Rectangle())
                            .onTapGesture(count: 2) { NSWorkspace.shared.open(item.url) }
                            .contextMenu { contextMenuItems(for: item) }
                    }
                }
            }
        }
        .navigationTitle(folderURL.lastPathComponent)
        .searchable(text: $vm.searchText)
        .toolbar {
            if fileIndexer.isIndexing(root: indexRoot) {
                ToolbarItem(placement: .status) {
                    HStack(spacing: 4) {
                        ProgressView()
                            .controlSize(.small)
                        Text("Indexing…")
                    }
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .help("Building a search index for this location so search stays fast.")
                }
            }
            ToolbarItem {
                Menu("Sort By") {
                    Button("Name") { sortKey = .name }
                    Button("Date Modified") { sortKey = .date }
                    Button("Size") { sortKey = .size }
                }
            }
        }
    }

    @ViewBuilder
    private func contextMenuItems(for item: FileItem) -> some View {
        Button("Open") { NSWorkspace.shared.open(item.url) }
        Button("Show in Finder") { NSWorkspace.shared.activateFileViewerSelecting([item.url]) }
        Divider()
        Button("Copy Path") {
            let pasteboard = NSPasteboard.general
            pasteboard.clearContents()
            pasteboard.setString(item.url.path, forType: .string)
        }
    }
}
