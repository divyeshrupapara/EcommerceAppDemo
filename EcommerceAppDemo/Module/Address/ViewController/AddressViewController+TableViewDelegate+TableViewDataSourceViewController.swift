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
    
    func textFieldDidBeginEditing(_ textField: UITextField) {
        if textField == txtState {
            isSelectingState = true
            pickerView.reloadAllComponents()
            if let selectedState = txtState.text,
               let index = stateList.firstIndex(of: selectedState) {
                pickerView.selectRow(index, inComponent: 0, animated: false)
            }
        } else if textField == txtCity {
            isSelectingState = false
            if txtState.text?.isEmpty ?? true {
                UIAlertController.showAlert(title: "Error", message: "Please select a state first.", viewController: self)
                textField.resignFirstResponder()
            } else {
                pickerView.reloadAllComponents()
                if let selectedCity = txtCity.text,
                   let index = cityList.firstIndex(of: selectedCity) {
                    pickerView.selectRow(index, inComponent: 0, animated: false)
                }
            }
        }
    }
}

extension AddressViewController: UIPickerViewDelegate, UIPickerViewDataSource {
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return isSelectingState ? stateList.count : cityList.count
    }
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return isSelectingState ? stateList[row] : cityList[row]
    }
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        if isSelectingState {
            selectedState = stateList[row]
            txtState.text = selectedState
            cityList = ClassState.cities(forState: selectedState!)
            txtCity.text = "" // reset city if state changes
            txtCity.isUserInteractionEnabled = true
        } else {
            selectedCity = cityList[row]
            txtCity.text = selectedCity
        }
    }
}

