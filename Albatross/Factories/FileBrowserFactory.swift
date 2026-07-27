//
//  FileBrowserFactory.swift
//  Albatross
//
//  Created by A Avinash Chidambaram on 27/07/26.
//

import Foundation

class FileBrowserFactory {
    static func createFileBrowsingViewModel(rootURL: URL)->FileBrowserViewModel {
        let fileSystemRepository = FileSystemRepository()
        let fileFetchingUseCase = FileFetchingUseCaseImpl(fileSystemRepository: fileSystemRepository)
        let fileBrowserViewModel = FileBrowserViewModel(rootURL: rootURL, fileFetchingUseCase: fileFetchingUseCase)
        return fileBrowserViewModel
    }
}
