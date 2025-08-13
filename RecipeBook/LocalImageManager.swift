//
//  LocalImageManager.swift
//  RecipeBook
//
//  Created by Liyana on 06/08/25.
//

import Foundation
import UIKit

class LocalImageManager {
    
    // Using a singleton for easy access throughout the app
    static let shared = LocalImageManager()
    
    private init() {}
    
    // Saves an image to the app's Documents directory
    func saveImageLocally(image: UIImage, completion: @escaping (String?) -> Void) {
        guard let documentsDirectory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else {
            completion(nil)
            return
        }
        
        let fileName = UUID().uuidString + ".jpeg"
        let fileURL = documentsDirectory.appendingPathComponent(fileName)
        
        guard let imageData = image.jpegData(compressionQuality: 0.8) else {
            completion(nil)
            return
        }
        
        do {
            try imageData.write(to: fileURL)
            print("Image saved locally at: \(fileURL.lastPathComponent)")
            completion(fileName)
        } catch {
            print("Error saving image locally: \(error.localizedDescription)")
            completion(nil)
        }
    }
    
    // Loads an image from the app's Documents directory
    func loadImageLocally(fileName: String) -> UIImage? {
        print("loading image locally")
        guard let documentsDirectory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else {
            return nil
        }
        let fileURL = documentsDirectory.appendingPathComponent(fileName)
        
        do {
            let imageData = try Data(contentsOf: fileURL)
            print("image ready")
            return UIImage(data: imageData)
        } catch {
            print("Error loading image locally: \(error.localizedDescription)")
            return nil
        }
    }
}
