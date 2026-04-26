//
//  AudioImportCoordinatorDelegate.swift
//  Akshara
//
//  Created by twixx  on 26/04/26.
//


import Foundation
protocol AudioImportCoordinatorDelegate: AnyObject{
    
    
    func audioImportCoordinator(_ coordinator : AudioImportCoordinator, url : URL)
    
    
    func audioImportCoordinatorDidCancel(_ coordinator : AudioImportCoordinator)
    
    func audioImportCoordinatorDidFail(_ coordinator : AudioImportCoordinator, error : Error)
    
}
