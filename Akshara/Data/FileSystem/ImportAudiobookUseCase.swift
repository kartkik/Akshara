//
//  ImportAudiobookUseCase.swift
//  Akshara
//
//  Created by twixx  on 26/04/26.
//

import Foundation

final class ImportAudiobookUseCase{
    private let storage: AudioFileStorage
    
    init(storage: AudioFileStorage) {
        self.storage = storage
    }
    
    
    func execute(url : URL)  throws  -> URL{
        try  storage.saveImportedFile(from: url)
    }
}
