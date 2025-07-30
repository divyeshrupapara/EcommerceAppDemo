//
//  ContactUsViewController.swift
//  EcommerceAppDemo
//
//  Created by Divyesh Rupapara on 11/07/25.
//

import UIKit

class ContactUsViewController: UIViewController {
    
    @IBOutlet weak var txtContactName: UITextField!
    @IBOutlet weak var txtContactEmail: UITextField!
    @IBOutlet weak var txtContactMessage: UITextView!
    @IBOutlet weak var btnContactSubmit: UIButton!
    
    var placeholderText = "Enter the message here... "
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = "Contact Us"
        // Do any additional setup after loading the view.
        
        setPadding(textfield: [txtContactName,txtContactEmail])
        
        viewStyle(textfield: [txtContactName,txtContactEmail,txtContactMessage, btnContactSubmit])
        
        txtContactMessage.textContainerInset = UIEdgeInsets(top: 10, left: 6, bottom: 10, right: 6)
        txtContactMessage.text = placeholderText
        txtContactMessage.textColor = .lightGray
    }
    
    func viewStyle(textfield: [UIView]){
        for item in textfield {
            item.viewStyle(cornerRadius: 8, borderWidth: 1, borderColor: .systemGray)
        }
    }
    
    func setPadding(textfield: [UITextField]){
        for item in textfield {
            item.setPadding(left: 10, right: 10)
        }
    }
    
    func isValidEmail(_ email: String) -> Bool {
        let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
        return NSPredicate(format: "SELF MATCHES %@", emailRegEx).evaluate(with: email)
    }
    
    @IBAction func btnContactSubmitClick(_ sender: Any) {
        
        let contactName = txtContactName.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let contactEmail = txtContactEmail.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let contactMessage = txtContactMessage.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""

        var missingFields = [String]()

        if contactName.isEmpty {
            missingFields.append("Name")
        }

        if contactEmail.isEmpty {
            missingFields.append("Email")
        }

        if contactMessage.isEmpty {
            missingFields.append("Message")
        }

        if !missingFields.isEmpty {
            let message = "Please enter:\n" + missingFields.joined(separator: "\n")
            UIAlertController.showAlert(title: "Missing Information", message: message, viewController: self)
        } else {
            let storyboard = UIStoryboard(name: "ProductStoryboard", bundle: nil)
            if let pVC = storyboard.instantiateViewController(withIdentifier: "ViewController") as? ViewController {
                self.navigationController?.pushViewController(pVC, animated: true)
            }

            UIAlertController.showAlert(title: "Thank You", message: "Your message has been sent successfully.", viewController: self)
        }
    }
}
