//
//  FileItem.swift
//  Albatross
//
//  Created by A Avinash Chidambaram on 27/07/26.
//
import Foundation
import AppKit

struct FileItem: Identifiable, Hashable {
    let id = UUID()
    let url: URL
    let name: String
    let isDirectory: Bool
    let isHidden: Bool
    let fileSize: Int
    let dateLastModified: Date?
    let dateCreated: Date?

    var icon: NSImage { NSWorkspace.shared.icon(forFile: url.path) }

    var formattedSize: String {
        isDirectory ? "--" : ByteCountFormatter.string(fromByteCount: Int64(fileSize), countStyle: .file)
    }
}
