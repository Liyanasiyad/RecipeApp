//
//  ProfileViewController.swift
//  RecipeBook
//
//  Created by Liyana on 07/08/25.
//

import UIKit
import FirebaseAuth
import FirebaseFirestore

class ProfileViewController: UIViewController, UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    
    // MARK: - Outlets
    @IBOutlet weak var myRecipesCollectionView: UICollectionView!
    @IBOutlet weak var usernameLabel: UILabel!
    @IBOutlet weak var profileImageView: UIImageView!
    
    // MARK: - Properties
    var myRecipes = [Recipe]()
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        myRecipesCollectionView.dataSource = self
        myRecipesCollectionView.delegate = self
        profileImageView.layer.cornerRadius = profileImageView.bounds.height / 2
        profileImageView.clipsToBounds = true
        fetchUserProfile()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        fetchMyRecipes()
    }
    
    // MARK: - Actions
    
    @IBAction func editPhotoButtonTappped(_ sender: Any) {
        // Handle photo editing logic
    }
    
    @IBAction func signOutButtonTapped(_ sender: Any) {
        do {
            try Auth.auth().signOut()
            print("user signed out successfully")
            navigateToLogin()
        } catch let signOutError as NSError {
            print("Error signing out: %@", signOutError)
        }
    }
    
    // MARK: - Collection View Delegate & Data Source
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return myRecipes.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "RecipeCell", for: indexPath) as? RecipeCell else {
            fatalError("Could not dequeue a RecipeCell.")
        }
        
        let recipe = myRecipes[indexPath.row]
        cell.recipeImageView.contentMode = .scaleAspectFill
        cell.recipeImageView.clipsToBounds = true
        
        // CORRECTED: Use LocalImageManager to load the local image.
        if let image = LocalImageManager.shared.loadImageLocally(fileName: recipe.imageFileName) {
            cell.recipeImageView.image = image
        } else {
            // Set a placeholder image if the local file is not found.
            cell.recipeImageView.image = UIImage(systemName: "photo")
        }
        
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let selectedRecipe = myRecipes[indexPath.row]
        self.performSegue(withIdentifier: "showRecipeDetail", sender: selectedRecipe)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {

        let cellHeight = collectionView.bounds.height
        let cellWidth = cellHeight * 0.8
        
        return CGSize(width: cellWidth, height: cellHeight)
    }
    private func loadImageFromDisk(fileName: String) -> UIImage? {
           guard let documentsDirectory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else {
               return nil
           }
           
           let fileURL = documentsDirectory.appendingPathComponent(fileName)
           
           guard FileManager.default.fileExists(atPath: fileURL.path) else {
               return nil
           }
           
           return UIImage(contentsOfFile: fileURL.path)
       }
    
    // MARK: - Navigation
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showRecipeDetail" {
            if let destinationVC = segue.destination as? RecipeDetailViewController,
               let recipe = sender as? Recipe {
                destinationVC.recipe = recipe
            }
        }
    }
    
    func navigateToLogin() {
        let mainStoryboard = UIStoryboard(name: "Main", bundle: nil)
        let loginVC = mainStoryboard.instantiateViewController(withIdentifier: "LoginViewController")
        
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first {
            window.rootViewController = loginVC
            window.makeKeyAndVisible()
        }
    }
    
    // MARK: - Firebase Functions
    
    func fetchUserProfile() {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        let db = Firestore.firestore()
        db.collection("users").document(uid).getDocument { [weak self] (document, error) in
            if let document = document, document.exists {
                let data = document.data()
                self?.usernameLabel.text = data?["username"] as? String
            }
        }
    }
    
    func fetchMyRecipes() {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        
        let db = Firestore.firestore()
        db.collection("recipes").whereField("authorId", isEqualTo: uid).getDocuments { [weak self] (snapshot, error) in
            if let error = error {
                print("Error fetching recipes: \(error.localizedDescription)")
                return
            }
            
            guard let documents = snapshot?.documents else { return }
            
            let recipes = documents.compactMap { document -> Recipe? in
                return try? document.data(as: Recipe.self)
            }
            
            self?.myRecipes = recipes
            self?.myRecipesCollectionView.reloadData()
        }
    }
}
