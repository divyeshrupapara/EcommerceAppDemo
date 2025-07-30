//
//  RegisterViewController+TextFieldDelegate.swift
//  EcommerceAppDemo
//
//  Created by Divyesh Rupapara on 10/07/25.
//

import UIKit

extension RegisterViewController : UITextFieldDelegate {
    
    //UITextField Methods
    func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
        return true
    }
    
    func textFieldDidBeginEditing(_ textField: UITextField) {
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        
        if textField == txtUserName && textField.returnKeyType == .next {
            txtUserName.resignFirstResponder()
            txtEmail.becomeFirstResponder()
        }else if textField == txtEmail {
            txtEmail.resignFirstResponder()
            txtPassword.becomeFirstResponder()
        }else if textField == txtPassword {
            txtPassword.resignFirstResponder()
            txtConfirmPassword.becomeFirstResponder()
        }else{
            txtPassword.resignFirstResponder()
        }
        return true
    }
}

extension RegisterViewController: UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        imgProfile.image = info[UIImagePickerController.InfoKey.editedImage] as? UIImage
        dismiss(animated: true)
    }
}
