//
//  SplashViewController.swift
//  EcommerceAppDemo
//
//  Created by Divyesh Rupapara on 10/07/25.
//

import UIKit

class SplashViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        self.title = "Splash"
        self.navigationController?.isNavigationBarHidden = true
    }
    
    override func viewDidAppear(_ animated: Bool) {
        sleep(3)
        //        if UserDefaults.standard.value(forKey: "isLoggedin") as? Bool == true {
        //            let storyboard = UIStoryboard(name: "ProductStoryboard", bundle: nil)
        //            if let pVC = storyboard.instantiateViewController(withIdentifier: "ViewController") as? ViewController {
        //                self.navigationController?.pushViewController(pVC, animated: true)
        //            }
        //        }else {
        //            let storyboard = UIStoryboard(name: "UserStoryboard", bundle: nil)
        //            if let pVC = storyboard.instantiateViewController(withIdentifier: "LogInViewController") as? LogInViewController {
        //                self.navigationController?.pushViewController(pVC, animated: true)
        //            }
        //        }
        
        if KeychainHelper.get(key: "isLoggedin") == "true" {
            let storyboard = UIStoryboard(name: "ProductStoryboard", bundle: nil)
            if let pVC = storyboard.instantiateViewController(withIdentifier: "ViewController") as? ViewController {
                self.navigationController?.pushViewController(pVC, animated: true)
            }
        }else {
            let storyboard = UIStoryboard(name: "UserStoryboard", bundle: nil)
            if let pVC = storyboard.instantiateViewController(withIdentifier: "LogInViewController") as? LogInViewController {
                self.navigationController?.pushViewController(pVC, animated: true)
            }
        }
    }
}
