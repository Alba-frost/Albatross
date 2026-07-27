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
    @Published var currentFileItems: [FileItem] = []
    // use case to fetch all files search and filter etc etc
    // responsibilities will be fetching, filtering for search etc perhaps write as well
    
    let keys: [URLResourceKey] = [.contentModificationDateKey]
    init(rootURL: URL, fileFetchingUseCase: FileFetchingUseCase) {
        self.rootURL = rootURL
        self.fileFetchingUseCase = fileFetchingUseCase
        fetchRootFiles(rootURL: rootURL)
    }
    
    func fetchRootFiles(rootURL: URL){
        let fileItems = fileFetchingUseCase.fetchAllData(fileURL: rootURL)
        currentFileItems = fileItems
    }
    
    
}
