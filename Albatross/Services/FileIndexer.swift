//
//  FileIndexer.swift
//  Albatross
//
//  Created by Diptayan Jash on 29/07/26.
//

import Foundation

final class FileIndexer: ObservableObject {
    @Published private(set) var indexingRoots: Set<URL> = []

    private let repository: FileFetchingRepositoryProtocol
    private let lock = NSLock()
    private var itemsByRoot: [URL: [FileItem]] = [:]
    private var rootsInFlight: Set<URL> = []

    init(repository: FileFetchingRepositoryProtocol = FileSystemRepository()) {
        self.repository = repository
    }

    func isIndexing(root: URL) -> Bool {
        indexingRoots.contains(root)
    }

    func ensureIndexed(root: URL) {
        lock.lock()
        let alreadyKnown = itemsByRoot[root] != nil || rootsInFlight.contains(root)
        if !alreadyKnown { rootsInFlight.insert(root) }
        lock.unlock()
        guard !alreadyKnown else { return }

        DispatchQueue.main.async { self.indexingRoots.insert(root) }
        Task.detached(priority: .utility) { [weak self] in
            guard let self else { return }
            let items = self.repository.retreiveAllItemsRecursively(rootURL: root)
            self.lock.lock()
            self.itemsByRoot[root] = items
            self.rootsInFlight.remove(root)
            self.lock.unlock()
            DispatchQueue.main.async { self.indexingRoots.remove(root) }
        }
    }

    func search(name: String, scopedTo folder: URL, root: URL) -> [FileItem]? {
        lock.lock()
        let items = itemsByRoot[root]
        lock.unlock()
        guard let items else { return nil }
        let folderPath = folder.path.hasSuffix("/") ? folder.path : folder.path + "/"
        return items.filter { $0.url.path.hasPrefix(folderPath) && $0.name.localizedCaseInsensitiveContains(name) }
    }
}
