//
//  FileBrowserFactory.swift
//  Albatross
//
//  Created by A Avinash Chidambaram on 27/07/26.
//

import Foundation

class FileBrowserFactory {
    static func createFileBrowsingViewModel(rootURL: URL, indexRoot: URL, fileIndexer: FileIndexer) -> FileBrowserViewModel {
        let fileSystemRepository = FileSystemRepository()
        let fileFetchingUseCase = FileFetchingUseCaseImpl(fileSystemRepository: fileSystemRepository)
        let search: (String) -> [FileItem] = { query in
            fileIndexer.search(name: query, scopedTo: rootURL, root: indexRoot)
                ?? fileFetchingUseCase.searchForFiles(fileURL: rootURL, name: query)
        }
        return FileBrowserViewModel(rootURL: rootURL, fileFetchingUseCase: fileFetchingUseCase, search: search)
    }
}
