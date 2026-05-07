//
//  LocalFileRepository.swift
//  Akshara
//
//  Created by twixx  on 06/05/26.
//

import Foundation
import CoreData
import UIKit

class LocalFileRepository {
  private let context : NSManagedObjectContext
    
    init(context: NSManagedObjectContext? = nil) {
         if let context = context {
             self.context = context
         } else {
             let appDelegate = UIApplication.shared.delegate as! AppDelegate
             self.context = appDelegate.persistentContainer.viewContext
         }
     }
    
    func fetchAllBooks() -> [Book]{
        
        
        let request: NSFetchRequest<BookEntity> = NSFetchRequest<BookEntity>(entityName: "Book")
        do{
            let entities =  try context.fetch(request)

        
        
        
            return entities.map{
                entity in
                var parsedGenre : Genre = .other
                
                if let genreString = entity.genre{
                    if let match = Genre.allCases.first(where: {$0.rawValue.lowercased() == genreString.lowercased()}){
                        parsedGenre = match
                    }
                }
                
                return Book(title: entity.id ?? "", author: entity.author ?? "", coverImageName: entity.coverImage ?? "", genre: parsedGenre)
            }
        }
        catch{
            return []
        }
        
    }
    
    
    
    func saveBook (id : UUID = UUID(), title : String, author : String, genre: String?, coverImage : String? , fileURL: String?){
        let entity = BookEntity(context: context)
        entity.id = title
        entity.author = author
        entity.genre = genre
        entity.coverImage = coverImage
//        entity.fileURL = fileURL
        
        do{
            try  context.save()

            
        }catch{
            
        }
        
    }
}
