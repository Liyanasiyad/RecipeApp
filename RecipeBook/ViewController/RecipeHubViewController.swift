//
//  RecipeHubViewController.swift
//  RecipeBook
//
//  Created by Liyana on 06/08/25.
//

import UIKit

class RecipeHubViewController: UIViewController {

    @IBOutlet weak var vegButton: UIButton!
    
    @IBOutlet weak var nonVegButton: UIButton!
    @IBOutlet weak var dessertButton: UIButton!
    var selectedCategory: String?
    override func viewDidLoad() {
        super.viewDidLoad()
        updateButtonSelection(for: "Vegetarian")
    }
    // MARK: - Actions
    @IBAction func categoryButtonTapped(_ sender: UIButton) {
        
        print("****************")
        print(sender.titleLabel?.text)
        guard let buttonTitle = sender.titleLabel?.text else { return }

                
                updateButtonSelection(for: buttonTitle)
        performSegue(withIdentifier: "showRecipesList", sender: sender)
            }

            // MARK: - Helper Functions
            private func updateButtonSelection(for category: String) {
                vegButton.backgroundColor = .systemGray5
                nonVegButton.backgroundColor = .systemGray5
                dessertButton.backgroundColor = .systemGray5
                switch category {
                case "Vegetarian":
                    vegButton.backgroundColor = .systemBlue
                case "Non-Vegetarian":
                    nonVegButton.backgroundColor = .systemBlue
                case "Desserts":
                    dessertButton.backgroundColor = .systemBlue
                default:
                    break
                }
            }
            
            // MARK: - Navigation
            override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
                print("Prepare for Segue called with identifier: \(segue.identifier ?? "nil") and sender type: \(type(of: sender))")
                if segue.identifier == "showRecipesList"{
                    let destinationVC = segue.destination as! RecipesListViewController
                    let button = sender as! UIButton
                    let buttonTitle = button.titleLabel?.text
                    
                    let firestoreCategoryName: String
                    switch buttonTitle {
                    case "Veg":
                        firestoreCategoryName = "Vegetarian"
                    case "Non-Veg":
                        firestoreCategoryName = "Non-Vegetarian"
                    case "Desserts":
                        firestoreCategoryName = "Desserts"
                    default:
                        firestoreCategoryName = "Vegetarian"
                        
                    }
    
                    print("Segue found! Passing category: \(firestoreCategoryName)")
                    destinationVC.selectedCategory = firestoreCategoryName
                } else {
                    print("Segue not found or cast failed. Check the segue identifier and connection.")
                }
            }
        }
