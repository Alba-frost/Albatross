//
//  LocationsStore.swift
//  Albatross
//
//  Created by Diptayan Jash on 29/07/26.
//


import Foundation

struct Location: Identifiable, Equatable {
    let id: URL
    let url: URL
    var name: String { url.lastPathComponent }
}

class LocationsStore: ObservableObject {
    @Published private(set) var locations: [Location] = []
    private let bookmarksKey = "SavedLocationBookmarks"

    init() {
        loadBookmarks()
    }

    deinit {
        locations.forEach { $0.url.stopAccessingSecurityScopedResource() }
    }

    func addLocation(url: URL) {
        guard !locations.contains(where: { $0.url == url }) else { return }
        guard url.startAccessingSecurityScopedResource() else { return }
        locations.append(Location(id: url, url: url))
        persistBookmarks()
    }

    func removeLocation(_ location: Location) {
        location.url.stopAccessingSecurityScopedResource()
        locations.removeAll { $0.id == location.id }
        persistBookmarks()
    }

    private func loadBookmarks() {
        let bookmarksData = UserDefaults.standard.array(forKey: bookmarksKey) as? [Data] ?? []
        locations = bookmarksData.compactMap { data in
            var isStale = false
            guard let url = try? URL(resolvingBookmarkData: data, options: [.withSecurityScope], bookmarkDataIsStale: &isStale),
                  !isStale, url.startAccessingSecurityScopedResource() else { return nil }
            return Location(id: url, url: url)
        }
    }

    private func persistBookmarks() {
        let bookmarksData = locations.compactMap { try? $0.url.bookmarkData(options: [.withSecurityScope], includingResourceValuesForKeys: nil, relativeTo: nil) }
        UserDefaults.standard.set(bookmarksData, forKey: bookmarksKey)
    }
}
