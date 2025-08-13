//
//  RecipesListViewController.swift
//  RecipeBook
//
//  Created by Liyana on 11/08/25.
//
import UIKit
import FirebaseFirestore


// MARK: - The corrected Recipe struct

class RecipesListViewController: UIViewController , UITableViewDelegate, UITableViewDataSource {
    
    @IBOutlet weak var recipeTableView: UITableView!
    var recipes = [Recipe]()
    var selectedCategory: String?
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.title = selectedCategory ?? "Recipes"
        
        recipeTableView.delegate = self
        recipeTableView.dataSource = self
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        if let category = selectedCategory {
            print("RecipesListVC: viewWillAppear - Selected category is '\(category)'. Now fetching recipes...")
            fetchRecipes(for: category)
        } else {
            print("RecipesListVC: viewWillAppear - Error, selectedCategory is nil. Cannot fetch recipes.")
        }
    }
    
    // MARK: - Firebase Fetching
    func fetchRecipes(for category: String) {
        let db = Firestore.firestore()
        db.collection("recipes")
            .whereField("category", isEqualTo: category)
            .getDocuments { [weak self] (querySnapshot, error) in
                guard let self = self else { return }
                
                if let error = error {
                    print("Error in fetching recipes: \(error.localizedDescription)")
                    return
                }
                
                guard let snapshot = querySnapshot else {
                    print("No documents snapshot found for category: \(category)")
                    self.recipes = []
                    self.recipeTableView.reloadData()
                    return
                }
                
                print("Found \(snapshot.documents.count) documents for category: '\(category)'")
                self.recipes = snapshot.documents.compactMap { document in
                    do {
                        let recipe = try document.data(as: Recipe.self)
                        print(recipe)
                        print("Successfully decoded recipe: \(recipe.title)")
                        return recipe
                    } catch {
                        print("Failed to decode recipe from document \(document.documentID): \(error.localizedDescription)")
                        return nil
                    }
                }
                DispatchQueue.main.async {
                    self.recipeTableView.reloadData()
                    print("Table View reloaded with \(self.recipes.count) recipes.")
                }
            }
    }
    
    // MARK: - Table View Data Source
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return recipes.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "RecipesListTableCell", for: indexPath) as? RecipesListTableCell else {
            fatalError("Could not dequeue a RecipesListTableCell. Check the cell identifier and class in the storyboard.")
        }
        
        let recipe = recipes[indexPath.row]
        
        cell.recipeTitleLabel.text = recipe.title
        
        if let image = LocalImageManager.shared.loadImageLocally(fileName: recipe.imageFileName) {
            cell.recipeImageView.image = image
        } else {
            cell.recipeImageView.image = UIImage(systemName: "photo")
        }
        
        return cell
    }
    
    // MARK: - UITableViewDelegate
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let selectedRecipe = recipes[indexPath.row]
        self.performSegue(withIdentifier: "showRecipes", sender: indexPath)
    }
    
    // MARK: - Navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showRecipes" {
            print("Segue identifier 'showRecipes' matches.")
                        
                        if let destinationVC = segue.destination as? RecipeDetailViewController {
                            print("Destination view controller is a RecipeDetailViewController.")
                            
                            if let indexPath = sender as? IndexPath {
                                print("Sender is an IndexPath! Row is \(indexPath.row).")
                                
                                let selectedRecipe = recipes[indexPath.row]
                                print("Passing recipe with title: \(selectedRecipe.title)")
                                destinationVC.recipe = selectedRecipe
                                
                            } else {
                                print("ERROR: The 'sender' object was not an IndexPath. It was \(type(of: sender)).")
                            }
                        } else {
                            print("ERROR: Could not cast destination to RecipeDetailViewController. Check the class in Storyboard.")
                        }
                    } else {
                        print("ERROR: Segue identifier '\(String(describing: segue.identifier))' does not match 'showRecipes'. Check your Storyboard!")
                    }
                }
            }
    
              
              

