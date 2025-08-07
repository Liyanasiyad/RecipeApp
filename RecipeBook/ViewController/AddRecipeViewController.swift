//
//  AddRecipeViewController.swift
//  RecipeBook
//
//  Created by Liyana on 05/08/25.
//

import UIKit
import FirebaseFirestore


class AddRecipeViewController: UIViewController, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    weak var delegate: AddRecipeViewControllerDelegate?

   
    @IBOutlet weak var recipeTitleTextField: UITextField!
    
   
    @IBOutlet weak var recipeImageView: UIImageView!
    
    @IBOutlet weak var ingredientsTextView: UITextView!
    
    
    @IBOutlet weak var instructionsTextView: UITextView!
    
    override func viewDidLoad() {
        super.viewDidLoad()

    }
    
    @IBAction func cancelButtonTapped(_ sender: UIBarButtonItem) {
        self.dismiss(animated: true , completion: nil)
    }

   
    @IBAction func saveButtonTapped(_ sender: UIBarButtonItem) {
        print("1. saving")
        guard let title = recipeTitleTextField.text, !title.isEmpty,
              let ingredients = ingredientsTextView.text, !ingredients.isEmpty,
              let instructions = instructionsTextView.text, !instructions.isEmpty,
              let image = recipeImageView.image else {
            let alert = UIAlertController(title: "Missing Information", message: "Please fill out all fields and select a photo.", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
            self.present(alert, animated: true, completion: nil)
            return
        }
        sender.isEnabled = false
        LocalImageManager.shared.saveImageLocally(image: image) { imageFileName in
            print("local save image complete")
            if let fileName = imageFileName {
                print("local image saved")
                self.saveRecipeToFirestore(title: title, ingredients: ingredients, instructions: instructions, imageFileName: fileName)
            }
            else {
                print("Error: Local image save failed.")
                sender.isEnabled = true
            }
        }
    }
         @IBAction func addPhotoButtonTapped(_ sender: Any) {
         
         print("Add Photo button Tapped")
         let imagePickerController = UIImagePickerController()
         imagePickerController.delegate = self
         imagePickerController.sourceType = .photoLibrary
         self.present(imagePickerController, animated: true, completion: nil)
        
    }
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            if let selectedImage = info[.originalImage] as? UIImage {
               
                recipeImageView.image = selectedImage
            }
            picker.dismiss(animated: true, completion: nil)
        }
        
        
        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
            picker.dismiss(animated: true, completion: nil)
        }

    
    // MARK: - Firebase Firestore Save Function
    
    private func saveRecipeToFirestore(title: String, ingredients: String, instructions: String, imageFileName: String) {
        let db = Firestore.firestore()
        let recipeData: [String: Any] = [
            "title": title,
            "ingredients": ingredients,
            "instructions": instructions,
            "imageFileName": imageFileName,
            "timestamp": FieldValue.serverTimestamp()
        ]
        
        db.collection("recipes").addDocument(data: recipeData) { error in
            if let error = error {
                print("Error adding document to Firestore: \(error.localizedDescription)")
            } else {
                print("Recipe saved successfully to Firestore!")
                self.delegate?.didSaveRecipe()
                self.dismiss(animated: true, completion: nil)
            }
        }
    }
}
