//
//  SceneDelegate.swift
//  RecipeBook
//
//  Created by Liyana on 05/08/25.
//

import UIKit
import FirebaseAuth

class SceneDelegate: UIResponder, UIWindowSceneDelegate,UITabBarControllerDelegate {

    var window: UIWindow?


    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = (scene as? UIWindowScene) else { return }
                
                let window = UIWindow(windowScene: windowScene)
                
                // Check if a user is already logged in
                if Auth.auth().currentUser != nil {
                    // User is signed in. Create the tab bar controller and set it as the root.
                    let tabBarController = createTabBarController()
                    window.rootViewController = tabBarController
                } else {
                    // No user is signed in. Show the Login screen first.
                    let mainStoryboard = UIStoryboard(name: "Main", bundle: nil)
                    let loginVC = mainStoryboard.instantiateViewController(withIdentifier: "LoginViewController")
                    window.rootViewController = loginVC
                }
                
                self.window = window
                window.makeKeyAndVisible()
            }
    func createTabBarController() -> UITabBarController {
        let tabBarController = UITabBarController()
            tabBarController.delegate = self
        
           
           
           let mainStoryboard = UIStoryboard(name: "Main", bundle: nil)
           
           // 1. Recipes Tab
           let recipeHubVC = mainStoryboard.instantiateViewController(withIdentifier: "RecipeHubViewController") as! RecipeHubViewController
           recipeHubVC.title = "Recipes"
           let recipesNavController = UINavigationController(rootViewController: recipeHubVC)
           recipesNavController.tabBarItem = UITabBarItem(title: "Recipes", image: UIImage(systemName: "fork.knife.circle"), tag: 0)
           let addPlaceholderVC = UIViewController()
            addPlaceholderVC.tabBarItem = UITabBarItem(title: "Add", image: UIImage(systemName: "plus.circle.fill"), tag: 1)
//        let addRecipeVC = AddRecipeViewController()
//           // Give the AddRecipeVC a tab bar item with a "+" icon
//           addRecipeVC.tabBarItem = UITabBarItem(title: "Add", image: UIImage(systemName: "plus.circle.fill"), tag: 1)
        let profileVC = mainStoryboard.instantiateViewController(withIdentifier: "ProfileViewController") as! ProfileViewController
        profileVC.title = "Profile"
        let profileNavController = UINavigationController(rootViewController: profileVC)
        profileNavController.tabBarItem = UITabBarItem(title: "Profile", image: UIImage(systemName: "person.circle"), tag: 2)
    
           tabBarController.viewControllers = [recipesNavController,addPlaceholderVC,profileNavController]
           
           return tabBarController
       }
    func tabBarController(_ tabBarController: UITabBarController, shouldSelect viewController: UIViewController) -> Bool {
           if viewController.tabBarItem.tag == 1 {
               let mainStoryboard = UIStoryboard(name: "Main", bundle: nil)
               let addRecipeVC = mainStoryboard.instantiateViewController(withIdentifier: "AddRecipeViewController") as! AddRecipeViewController
               let navigationController = UINavigationController(rootViewController: addRecipeVC)
               tabBarController.present(navigationController, animated: true, completion: nil)
               return false
           }
           return true
       }
   }
  
    func sceneDidDisconnect(_ scene: UIScene) {
        // Called as the scene is being released by the system.
        // This occurs shortly after the scene enters the background, or when its session is discarded.
        // Release any resources associated with this scene that can be re-created the next time the scene connects.
        // The scene may re-connect later, as its session was not necessarily discarded (see `application:didDiscardSceneSessions` instead).
    }

    func sceneDidBecomeActive(_ scene: UIScene) {
        // Called when the scene has moved from an inactive state to an active state.
        // Use this method to restart any tasks that were paused (or not yet started) when the scene was inactive.
    }

    func sceneWillResignActive(_ scene: UIScene) {
        // Called when the scene will move from an active state to an inactive state.
        // This may occur due to temporary interruptions (ex. an incoming phone call).
    }

    func sceneWillEnterForeground(_ scene: UIScene) {
        // Called as the scene transitions from the background to the foreground.
        // Use this method to undo the changes made on entering the background.
    }

    func sceneDidEnterBackground(_ scene: UIScene) {
        // Called as the scene transitions from the foreground to the background.
        // Use this method to save data, release shared resources, and store enough scene-specific state information
        // to restore the scene back to its current state.
    }




