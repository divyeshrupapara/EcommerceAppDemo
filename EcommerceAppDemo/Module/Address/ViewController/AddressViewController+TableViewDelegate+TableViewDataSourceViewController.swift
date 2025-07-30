//
//  AddressViewController+TableViewDelegate+TableViewDataSourceViewController.swift
//  EcommerceAppDemo
//
//  Created by Divyesh Rupapara on 18/07/25.
//

import UIKit

extension AddressViewController : UITextFieldDelegate {
    
    //UITextField Methods
    func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
        return true
    }
    
    func textFieldDidBeginEditing(_ textField: UITextField) {
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        
        if textField == txtFirstName && textField.returnKeyType == .next {
            txtFirstName.resignFirstResponder()
            txtLastName.becomeFirstResponder()
        } else if textField == txtLastName && textField.returnKeyType == .next {
            txtLastName.resignFirstResponder()
            txtEmail.becomeFirstResponder()
        }else if textField == txtEmail && textField.returnKeyType == .next {
            txtEmail.resignFirstResponder()
            txtMobileNo.becomeFirstResponder()
        }else if textField == txtMobileNo && textField.returnKeyType == .next {
            txtMobileNo.resignFirstResponder()
            txtDob.becomeFirstResponder()
        }else if textField == txtDob && textField.returnKeyType == .next {
            txtDob.resignFirstResponder()
            txtState.becomeFirstResponder()
        }else if textField == txtState && textField.returnKeyType == .next {
            txtState.resignFirstResponder()
            txtCity.becomeFirstResponder()
        }else if textField == txtCity && textField.returnKeyType == .next {
            txtCity.resignFirstResponder()
            txtAddressLine1.becomeFirstResponder()
        }else if textField == txtAddressLine1 && textField.returnKeyType == .next {
            txtAddressLine1.resignFirstResponder()
            txtAddressLine2.becomeFirstResponder()
        }else if textField == txtAddressLine2 && textField.returnKeyType == .next {
            txtAddressLine2.resignFirstResponder()
            txtPincode.becomeFirstResponder()
        }else{
            txtPincode.resignFirstResponder()
        }
        return true
    }
}
