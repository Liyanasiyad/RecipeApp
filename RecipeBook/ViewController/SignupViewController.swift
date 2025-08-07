//
//  SignupViewController.swift
//  RecipeBook
//
//  Created by Liyana on 07/08/25.
//

import UIKit
import FirebaseAuth
import FirebaseFirestore

class SignupViewController: UIViewController {
    
    @IBOutlet weak var createAccountLabel: UILabel!
    
    @IBOutlet weak var usernameTextField: UITextField!
    
    @IBOutlet weak var passwordTextField: UITextField!
    @IBOutlet weak var emailTextField: UITextField!
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    @IBAction func signupButtonTapped(_ sender: Any) {
        guard let username = usernameTextField.text, !username.isEmpty,
              let email = emailTextField.text, !email.isEmpty,
              let password = passwordTextField.text, !password.isEmpty else {
            
            print("Error: All fields must be filled.")
            return
        }
        Auth.auth().createUser(withEmail: email, password: password) { [weak self] authResult, error in
            if let error = error {
                print("Error creating user: \(error.localizedDescription)")
                return
            }
            
           
            guard let uid = authResult?.user.uid else {
                print("Error: User ID not found.")
                return
            }
            
         
            let db = Firestore.firestore()
            db.collection("users").document(uid).setData([
                "username": username,
                "email": email,
                "uid": uid,
                "createdAt": FieldValue.serverTimestamp()
            ]) { error in
                if let error = error {
                    print("Error writing user to Firestore: \(error.localizedDescription)")
                    return
                }
                print("User data saved successfully to Firestore!")
                
             
                self?.navigateToHome()
            }
        }
    }
    
    func navigateToHome() {
        let mainStoryboard = UIStoryboard(name: "Main", bundle: nil)
        let recipeHubVC = mainStoryboard.instantiateViewController(withIdentifier: "RecipeHubViewController") as! RecipeHubViewController
        
        let homeNavController = UINavigationController(rootViewController: recipeHubVC)
        
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first {
            window.rootViewController = homeNavController
            window.makeKeyAndVisible()
        }
    }
    
    @IBAction func loginButtonTapped(_ sender: Any) {
        self.performSegue(withIdentifier: "showLogin", sender: self)
    }
    
}
