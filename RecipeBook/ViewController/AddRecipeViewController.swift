//
//  AddRecipeViewController.swift
//  RecipeBook
//
//  Created by Liyana on 05/08/25.
//

import UIKit
import FirebaseFirestore
import FirebaseAuth

// A delegate protocol to notify the previous view controller that a recipe was saved.
protocol AddRecipeViewControllerDelegate: AnyObject {
    func didSaveRecipe()
}

class AddRecipeViewController: UIViewController, UIImagePickerControllerDelegate, UINavigationControllerDelegate, UIPickerViewDataSource, UIPickerViewDelegate {
    
    weak var delegate: AddRecipeViewControllerDelegate?
    
    // MARK: - Outlets
    @IBOutlet weak var recipeTitleTextField: UITextField!
    @IBOutlet weak var recipeImageView: UIImageView!
    @IBOutlet weak var ingredientsTextView: UITextView!
    @IBOutlet weak var instructionsTextView: UITextView!
    @IBOutlet weak var categoryPickerView: UIPickerView! // New outlet for the picker view
    
    // MARK: - Properties
    let categories = ["Non-Vegetarian", "Vegetarian", "Desserts"]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        categoryPickerView.dataSource = self
        categoryPickerView.delegate = self
    }
    
    // MARK: - Actions
    @IBAction func cancelButtonTapped(_ sender: UIBarButtonItem) {
        self.dismiss(animated: true, completion: nil)
    }
    
    @IBAction func saveButtonTapped(_ sender: UIBarButtonItem) {
       
        guard let title = recipeTitleTextField.text, !title.isEmpty,
              let ingredients = ingredientsTextView.text, !ingredients.isEmpty,
              let instructions = instructionsTextView.text, !instructions.isEmpty,
              let image = recipeImageView.image,
              let authorId = Auth.auth().currentUser?.uid else {
            let alert = UIAlertController(title: "Missing Information", message: "Please fill out all fields and select a photo.", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
            self.present(alert, animated: true, completion: nil)
            return
        }
    
        let selectedCategoryIndex = categoryPickerView.selectedRow(inComponent: 0)
        let category = categories[selectedCategoryIndex]
        sender.isEnabled = false

        LocalImageManager.shared.saveImageLocally(image: image) { imageFileName in
            if let fileName = imageFileName {
                self.saveRecipeToFirestore(
                    title: title,
                    ingredients: ingredients,
                    instructions: instructions,
                    imageFileName: fileName,
                    category: category,
                    authorId: authorId
                )
            } else {
                print("Error: Local image save failed.")
                sender.isEnabled = true
            }
        }
    }
    
    @IBAction func addPhotoButtonTapped(_ sender: Any) {
        let imagePickerController = UIImagePickerController()
        imagePickerController.delegate = self
        imagePickerController.sourceType = .photoLibrary
        self.present(imagePickerController, animated: true, completion: nil)
    }
    
    // MARK: - UIImagePickerControllerDelegate
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        if let selectedImage = info[.originalImage] as? UIImage {
            recipeImageView.image = selectedImage
        }
        picker.dismiss(animated: true, completion: nil)
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true, completion: nil)
    }
    
    // MARK: - UIPickerViewDataSource & UIPickerViewDelegate
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return categories.count
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return categories[row]
    }
    
    // MARK: - Firebase Firestore Save Function
    private func saveRecipeToFirestore(title: String, ingredients: String, instructions: String, imageFileName: String, category: String, authorId: String) {
        let db = Firestore.firestore()
        
        let recipeData: [String: Any] = [
            "title": title,
            "ingredients": ingredients,
            "instructions": instructions,
            "imageFileName": imageFileName,
            "category": category,
            "authorId": authorId,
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
