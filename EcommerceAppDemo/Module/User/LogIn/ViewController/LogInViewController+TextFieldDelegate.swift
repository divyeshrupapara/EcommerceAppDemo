//
//  LogInViewController+TextFieldDelegate.swift
//  EcommerceAppDemo
//
//  Created by Divyesh Rupapara on 10/07/25.
//

import UIKit

extension LogInViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if textField == txtEmail && textField.returnKeyType == .next {
            txtEmail.resignFirstResponder()
            txtPassword.becomeFirstResponder()
        }else if textField == txtPassword && textField.returnKeyType == .done {
            txtPassword.resignFirstResponder()
        }
        return true
    }
}

