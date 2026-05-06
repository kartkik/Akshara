//
//  LocalFileRepository.swift
//  Akshara
//
//  Created by twixx  on 06/05/26.
//

import Foundation
import CoreData

class LocalFileRepository {
  private let context : NSManagedObjectContext
    
    init(context: NSManagedObjectContext) {
        self.context = context
    }
}
