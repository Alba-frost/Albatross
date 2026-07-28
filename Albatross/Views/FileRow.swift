//
//  FileRow.swift
//  Albatross
//
//  Created by Diptayan Jash on 29/07/26.
//

import SwiftUI

struct FileRow: View {
    let item: FileItem
    var locationSubtitle: String?

    var body: some View {
        HStack {
            Image(nsImage: item.icon)
                .resizable()
                .frame(width: 20, height: 20)
            VStack(alignment: .leading) {
                Text(item.name)
                if let locationSubtitle {
                    Text("in \(locationSubtitle)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                        .truncationMode(.head)
                } else {
                    Text(item.dateLastModified?.formatted(date: .abbreviated, time: .shortened) ?? "—")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            Spacer()
            Text(item.formattedSize)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }
}
