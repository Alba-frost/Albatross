//
//  FileBrowserViewModel.swift
//  Albatross
//
//  Created by A Avinash Chidambaram on 27/07/26.
//
import Foundation

class FileBrowserViewModel: ObservableObject {
    private let rootURL: URL
    private let fileFetchingUseCase: FileFetchingUseCase
    private let search: (String) -> [FileItem]
    @Published var currentFileItems: [FileItem] = []
    @Published var isLoading = false
    @Published var searchText: String = "" {
        didSet {
            guard oldValue != searchText else { return }
            searchTask?.cancel()
            if searchText.isEmpty {
                fetchRootFiles(rootURL: rootURL)
                return
            }
            let query = searchText
            let search = self.search
            searchTask = Task { [weak self] in
                try? await Task.sleep(nanoseconds: 250_000_000) // debounce
                guard !Task.isCancelled else { return }
                let results = await Task.detached(priority: .userInitiated) {
                    search(query)
                }.value
                guard !Task.isCancelled else { return }
                await MainActor.run { self?.currentFileItems = results }
            }
        }
    }
    private var searchTask: Task<Void, Never>?

    let keys: [URLResourceKey] = [.contentModificationDateKey]
    init(rootURL: URL, fileFetchingUseCase: FileFetchingUseCase, search: @escaping (String) -> [FileItem]) {
        self.rootURL = rootURL
        self.fileFetchingUseCase = fileFetchingUseCase
        self.search = search
        fetchRootFiles(rootURL: rootURL)
    }

    func fetchRootFiles(rootURL: URL){
        isLoading = true
        currentFileItems = fileFetchingUseCase.fetchAllData(fileURL: rootURL)
        isLoading = false
    }
    
    
}
