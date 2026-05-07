//
//  ImportAudiobookUseCase.swift
//  Akshara
//
//  Created by twixx  on 26/04/26.
//

import Foundation

final class ImportAudiobookUseCase{
    private let storage: AudioFileStorage
    private let metadataService : AudiobookMetadataService
    private let localRepo : LocalFileRepository
    init(storage: AudioFileStorage, metadataService: AudiobookMetadataService, localRepo: LocalFileRepository) {
        self.storage = storage
        self.metadataService = metadataService
        self.localRepo = localRepo
    }
    
    
    func execute(url : URL)  async throws  -> URL{
      let localURL =   try  storage.saveImportedFile(from: url)
      let metaData =  try await metadataService.extractMetadata(from: localURL)
        
        
       try localRepo.saveBook(title: metaData.id, author: metaData.author ?? "", genre: metaData.genre)
        
        return localURL
    }
}
