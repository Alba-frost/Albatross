//
//  FileFetchingRepository.swift
//  Albatross
//
//  Created by A Avinash Chidambaram on 27/07/26.
//

import Foundation

protocol FileFetchingRepositoryProtocol {
    func retreiveAllItems(rootURL: URL) -> [FileItem]
    func retreiveSpecificItems(rootURL: URL, name: String) -> [FileItem]
    func retreiveAllItemsRecursively(rootURL: URL) -> [FileItem]
}
