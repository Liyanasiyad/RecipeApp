//
//  ViewController.swift
//  RecipeBook
//
//  Created by Liyana on 05/08/25.
//

//import UIKit
//import FirebaseFirestore
//import FirebaseAuth
//class RecipesViewController: UIViewController, UITableViewDelegate, UITableViewDataSource, AddRecipeViewControllerDelegate {
//
//    @IBOutlet weak var recipesTableView: UITableView!
//    var recipes = [Recipe]()
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        self.title = "My Recipes"
//        recipesTableView.delegate = self
//        recipesTableView.dataSource = self
//        //recipesTableView.register(UITableViewCell.self, forCellReuseIdentifier: "RecipeCell")
//        fetchRecipes()
//    }
//    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
//        print("prepare for segue is working")
//        if segue.identifier == "toAddRecipe" {
//            print("segue is working now checking the destination")
//            guard let navController = segue.destination as? UINavigationController else {
//                return
//            }
//            guard let destinationVC = navController.topViewController as? AddRecipeViewController else {
//                return
//            }
//            destinationVC.delegate = self
//        }
//        else if segue.identifier == "toRecipeDetail" {
//            print("segue to recipe detail")
//            guard let destinationVC = segue.destination as? RecipeDetailViewController,
//                  let indexPath = recipesTableView.indexPathForSelectedRow else {
//                return
//            }
//            let selectedRecipe = recipes[indexPath.row]
//            destinationVC.recipe = selectedRecipe
//        }
//    }
//    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
//        return recipes.count
//    }
//   func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
//       let cell = tableView.dequeueReusableCell(withIdentifier: "RecipeCell", for: indexPath)
//       let recipe = recipes[indexPath.row]
//       cell.textLabel?.text = recipe.title
//       return cell
//    }
//    func fetchRecipes() {
//        guard let authorId = Auth.auth().currentUser?.uid else {
//                   print("No authenticated user found.")
//                   return
//               }
//            let db = Firestore.firestore()
//            db.collection("recipes").order(by: "timestamp", descending: true).getDocuments { snapshot, error in
//                if let error = error {
//                    print("Error fetching recipes: \(error)")
//                    return
//                }
//                
//                guard let documents = snapshot?.documents else {
//                    print("No recipes found.")
//                    return
//                }
//                
//                self.recipes.removeAll()
//                
//                for document in documents {
//                                    let data = document.data()
//                                    if let title = data["title"] as? String,
//                                       let ingredients = data["ingredients"] as? String,
//                                       let instructions = data["instructions"] as? String,
//                                       let imageFileName = data["imageFileName"] as? String,
//                                       let category = data["category"] as? String { // Correctly retrieve 'category'
//                                        
//                                        let newRecipe = Recipe(
//                                            title: title,
//                                            ingredients: ingredients,
//                                            instructions: instructions,
//                                            imageFileName: imageFileName,
//                                            category: category, // Use the retrieved 'category'
//                                            authorId: authorId, timestamp: Date
//                                           
//                                        )
//                                        self.recipes.append(newRecipe)
//                                    }
//                                }
//                                self.recipesTableView.reloadData()
//                            }
//                     }
//    @IBAction func addRecipeButtonTapped(_ sender: Any) {
//        print("add Recipe Tapped")
//    }
//    func didSaveRecipe() {
//          print("Delegate method called! A recipe was saved.")
//        self.fetchRecipes()
//         
//      }
//}
//
