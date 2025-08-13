//
//  Recipe.swift
//  RecipeBook
//
//  Created by Liyana on 05/08/25.
//

import Foundation
import FirebaseFirestore
struct Recipe: Codable, Identifiable {
    @DocumentID var id: String?
     let title: String
     let ingredients: String
     let instructions: String
     let imageFileName: String
     let category: String?
     let authorId: String
     let timestamp: Date?
 }
