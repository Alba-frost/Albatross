//
//  FileFetchingUseCaseImpl.swift
//  Albatross
//
//  Created by A Avinash Chidambaram on 27/07/26.
//

import Foundation

class FileFetchingUseCaseImpl: FileFetchingUseCase {
    // TODO: add a chaching repository impl as well and include that here so these methods will include all caching methodologies as well
    
    private let fileSystemRepository: FileFetchingRepositoryProtocol
    
    init(fileSystemRepository: FileFetchingRepositoryProtocol) {
        self.fileSystemRepository = fileSystemRepository
    }
    
    func fetchAllData(fileURL: URL) -> [FileItem] {
        return fileSystemRepository.retreiveAllItems(rootURL: fileURL)
    }
    
    func searchForFiles(fileURL: URL, name: String) -> [FileItem] {
        return fileSystemRepository.retreiveSpecificItems(rootURL: fileURL, name: name)
    }
    
    
    
}
