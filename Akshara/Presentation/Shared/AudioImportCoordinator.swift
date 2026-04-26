//
//  AudioImportCoordinator.swift
//  Akshara
//
//  Created by twixx  on 26/04/26.
//

import UIKit
import UniformTypeIdentifiers

final class AudioImportCoordinator: NSObject, UIDocumentPickerDelegate{
    
    weak var delegate : AudioImportCoordinatorDelegate?
    
    
    func start(from VC: UIViewController){
        let picker = UIDocumentPickerViewController(forOpeningContentTypes: [.audio] )
        picker.delegate = self
        picker.allowsMultipleSelection = false
        picker.modalPresentationStyle = .formSheet
        VC.present(picker, animated: false)
    }
    
    
    func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
        guard  let url = urls.first else {
            return
        }
        
        delegate?.audioImportCoordinator(self, url: url)
        
        
    }
    
    
    func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
        delegate?.audioImportCoordinatorDidCancel(self)
    }
    
    
    
}



