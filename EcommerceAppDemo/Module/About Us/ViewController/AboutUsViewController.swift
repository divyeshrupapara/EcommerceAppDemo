//
//  AboutUsViewController.swift
//  EcommerceAppDemo
//
//  Created by Divyesh Rupapara on 11/07/25.
//

import UIKit

class AboutUsViewController: UIViewController {
    
    var objPageType: PageType = .AboutUs
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = "About Us"
        // Do any additional setup after loading the view.
        if objPageType == .AboutUs {
            self.title = "About Us"
        } else if objPageType == .PrivacyPolicy {
            self.title = "Privacy Policy"
        } else if objPageType == .TermsAndConditions {
            self.title = "Terms and Conditions"
        }
    }
    
}
