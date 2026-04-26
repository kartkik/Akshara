//
//  AudioFileStorage.swift
//  Akshara
//
//  Created by twixx  on 26/04/26.
//

import Foundation

final class AudioFileStorage {
    
    
    private let folder = "aksharabooks"
    
    
    func saveImportedFile(from externalURL: URL) throws -> URL {

            let access = externalURL.startAccessingSecurityScopedResource()

            defer {
                if access {
                    externalURL.stopAccessingSecurityScopedResource()
                }
            }

            let fm = FileManager.default

            let documents = fm.urls(
                for: .documentDirectory,
                in: .userDomainMask
            )[0]

            let folderURL = documents.appendingPathComponent(folder)

            if !fm.fileExists(atPath: folderURL.path) {
                try fm.createDirectory(
                    at: folderURL,
                    withIntermediateDirectories: true
                )
            }

            let destinationURL = folderURL.appendingPathComponent(
                externalURL.lastPathComponent
            )

            if fm.fileExists(atPath: destinationURL.path) {
                try fm.removeItem(at: destinationURL)
            }

            try fm.copyItem(
                at: externalURL,
                to: destinationURL
            )

            return destinationURL
        }
}
