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
        self.title = self.recipe?.title
        guard let recipe = recipe else {
            print("Error: No recipe data received.")
            return
        }
        recipeTitleLabel.text = recipe.title
        ingredientsTextView.text = recipe.ingredients
        instructionsTextView.text = recipe.instructions
        if let image = LocalImageManager.shared.loadImageLocally(fileName: recipe.imageFileName) {
            recipeImageView.image = image
            
        }
        else {
            recipeImageView.image = UIImage(systemName: "photo")
        }
    }
}
