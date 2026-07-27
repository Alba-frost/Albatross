//
//  FileFetchingUseCase.swift
//  Albatross
//
//  Created by A Avinash Chidambaram on 27/07/26.
//

import Foundation

protocol FileFetchingUseCase {
    func fetchAllData(fileURL: URL) -> [FileItem]
    func searchForFiles(fileURL: URL, name: String) -> [FileItem]
}
