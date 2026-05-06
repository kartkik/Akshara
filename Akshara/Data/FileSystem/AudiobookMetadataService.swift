//
//  AudiobookMetadataService.swift
//  Akshara
//
//  Created by twixx  on 06/05/26.
//

import Foundation
import AVFoundation

final class AudiobookMetadataService {
    func extractMetadata(from url: URL) async throws -> (title: String?, author: String?, genre: String?, artwork: Data?) {
        let asset = AVAsset(url: url)
        
        var title: String?
        var author: String?
        var genre: String?
        var artwork: Data?
        
        do {
            let commonMetadata = try await asset.load(.commonMetadata)
            for item in commonMetadata {
                guard let key = item.commonKey?.rawValue else { continue }
                
                let value = try await item.load(.value)
                
                switch key {
                case AVMetadataKey.commonKeyTitle.rawValue:
                    title = value as? String
                case AVMetadataKey.commonKeyArtist.rawValue, AVMetadataKey.commonKeyAuthor.rawValue:
                    author = value as? String
                case AVMetadataKey.commonKeyType.rawValue, AVMetadataKey.commonKeySubject.rawValue:
                    genre = value as? String
                case AVMetadataKey.commonKeyArtwork.rawValue:
                    if let data = value as? Data {
                        artwork = data
                    }
                default:
                    break
                }
            }
        } catch {
            print("Error loading commonMetadata: \(error)")
        }
        
        if genre == nil {
            do {
                let metadata = try await asset.load(.metadata)
                for item in metadata {
                    if item.identifier == .id3MetadataContentType {
                        if let value = try await item.load(.value) as? String {
                            genre = value
                        }
                    }
                }
            } catch {
                 print("Error loading metadata formats: \(error)")
            }
        }
        
        if title == nil || title!.isEmpty {
            title = url.deletingPathExtension().lastPathComponent
        }
        
        return (title, author, genre, artwork)
    }
}
