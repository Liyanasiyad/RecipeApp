//
//  RecipeDetailViewController.swift
//  RecipeBook
//
//  Created by Liyana on 06/08/25.
//

import UIKit

class RecipeDetailViewController: UIViewController {
    var recipe: Recipe?
    
    @IBOutlet weak var recipeImageView: UIImageView!
    @IBOutlet weak var recipeTitleLabel: UILabel!
    
    @IBOutlet weak var instructionsTextView: UITextView!
    @IBOutlet weak var ingredientsTextView: UITextView!
    override func viewDidLoad() {
           super.viewDidLoad()
        if let recipeData = recipe {
                    // Data was successfully received, now display it.
                    recipeTitleLabel.text = recipeData.title
                    ingredientsTextView.text = recipeData.ingredients
                    instructionsTextView.text = recipeData.instructions
                   if let image = LocalImageManager.shared.loadImageLocally(fileName: recipeData.imageFileName) {
                            recipeImageView.image = image
                            print("RecipeDetailVC: Successfully loaded image from file system.")
                        } else {
                            // This is a fallback in case the local image fails to load
                            print("RecipeDetailVC: Failed to load local image. Using placeholder.")
                            recipeImageView.image = UIImage(systemName: "photo")
                        }
            
            
                } else {
                    // This is the error you are seeing
                    print("Error: No recipe data was received. Check the segue and prepare for segue method.")
                }
            }
        }
   
