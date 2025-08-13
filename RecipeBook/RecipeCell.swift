//
//  RecipeCell.swift
//  RecipeBook
//
//  Created by Liyana on 08/08/25.
//

import UIKit

class RecipeCell: UICollectionViewCell {
    
    
    @IBOutlet weak var recipeImageView: UIImageView!
    
    override func prepareForReuse() {
            super.prepareForReuse()
            
            recipeImageView.image = nil
        }
}
