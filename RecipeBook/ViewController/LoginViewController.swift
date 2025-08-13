//
//  LoginViewController.swift
//  RecipeBook
//
//  Created by Liyana on 07/08/25.
//

import UIKit
import FirebaseAuth

class LoginViewController: UIViewController {
    
    @IBOutlet weak var emailTextField: UITextField!
    
    @IBOutlet weak var passwordTextField: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()

    }

    @IBAction func LoginButtonTapped(_ sender: Any) {
        guard let email = emailTextField.text, !email.isEmpty,
                let password = passwordTextField.text, !password.isEmpty else {
            return
        }
        Auth.auth().signIn(withEmail: email, password: passwordTextField.text!) { (result, error) in
            if let error = error {
                print("Failed to login: \(error.localizedDescription)")
                return
            }
            self.navigateToHome()
        }
    }
//    func navigateToHome() {
//        let mainStoryboard = UIStoryboard(name: "Main", bundle: nil)
//        let recipeHubVc = mainStoryboard.instantiateViewController(withIdentifier: "RecipeHubViewController")
//        let homeNavController = UINavigationController(rootViewController: recipeHubVc)
//        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
//           let window = windowScene.windows.first {
//            window.rootViewController = homeNavController
//            window.makeKeyAndVisible()
//        }
//                
//    }
    func navigateToHome() {
        // Get the SceneDelegate instance
        guard let sceneDelegate = UIApplication.shared.connectedScenes
            .first?.delegate as? SceneDelegate else { return }

        // Use the helper function in SceneDelegate to create the TabBarController
        let tabBarController = sceneDelegate.createTabBarController()
        
        // Set the tab bar controller as the root of the app's window
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first {
            window.rootViewController = tabBarController
            window.makeKeyAndVisible()
        }
    }
    @IBAction func signupButtonTapped(_ sender: Any) {
        self.performSegue(withIdentifier: "showSignUp", sender: self)
    }
}
