//
//  AddressViewController.swift
//  EcommerceAppDemo
//
//  Created by Divyesh Rupapara on 18/07/25.
//

import UIKit

class AddressViewController: UIViewController {
    
    @IBOutlet weak var txtFirstName: UITextField!
    @IBOutlet weak var txtLastName: UITextField!
    @IBOutlet weak var txtEmail: UITextField!
    @IBOutlet weak var txtMobileNo: UITextField!
    @IBOutlet weak var txtDob: UITextField!
    @IBOutlet weak var txtState: UITextField!
    @IBOutlet weak var pickerViewState: UIPickerView!
    @IBOutlet weak var txtCity: UITextField!
    @IBOutlet weak var pickerViewCity: UIPickerView!
    @IBOutlet weak var txtAddressLine1: UITextField!
    @IBOutlet weak var txtAddressLine2: UITextField!
    @IBOutlet weak var txtPincode: UITextField!
    @IBOutlet weak var btnAddressSubmit: UIButton!
    
    var selectedState: String?
       var selectedCity: String?
       var isSelectingState = true
       let stateList = ClassState.stateList
       var cityList: [String] = []
       let pickerView = UIPickerView()

    var objAddress: ClassAddress?
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.title = "Add Address"
        
        pickerView.delegate = self
        pickerView.dataSource = self
        
        txtState.delegate = self
        txtCity.delegate = self
        
        txtState.inputView = pickerView
        txtCity.inputView = pickerView
        
        if let obj = objAddress {
            self.title = "Edit Address"
            btnAddressSubmit.setTitle("Update Address", for: .normal)
            txtFirstName.text = obj.strFirstName
            txtLastName.text = obj.strLastName
            txtEmail.text = obj.strEmail
            txtMobileNo.text = "\(obj.intMobileNo)"
            txtDob.text = "\(obj.intDob)"
            txtState.text = obj.strState
            txtCity.text = obj.strCity
            txtAddressLine1.text = obj.strAddressLine1
            txtAddressLine2.text = obj.strAddressLine2
            txtPincode.text = "\(obj.intPincode)"
        }
        
        setPadding(textfield: [txtDob,txtFirstName,txtLastName,txtEmail,txtMobileNo,txtState,txtCity,txtAddressLine1,txtAddressLine2,txtPincode])

        viewStyle(textfield: [txtDob, txtFirstName, txtLastName, txtEmail, txtMobileNo, txtState, txtCity, txtAddressLine1, txtAddressLine2, txtPincode, btnAddressSubmit])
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
    
    @IBAction func btnSetCityClick(_ sender: Any) {
    }
    
    @IBAction func btnAddressSubmitClick(_ sender: Any) {
        
        // Collect field values once
            let firstName = txtFirstName.text ?? ""
            let lastName = txtLastName.text ?? ""
            let email = txtEmail.text ?? ""
            let mobile = txtMobileNo.text ?? ""
            let dob = txtDob.text ?? ""
            let state = txtState.text ?? ""
            let city = txtCity.text ?? ""
            let address1 = txtAddressLine1.text ?? ""
            let address2 = txtAddressLine2.text ?? ""
            let pincode = txtPincode.text ?? ""

            // Validate fields using helper
            let validations = [
                (firstName, "Please enter your first name."),
                (lastName, "Please enter your last name."),
                (email, "Please enter your email."),
                (mobile, "Please enter your mobile number."),
                (dob, "Please enter your date of birth."),
                (state, "Please enter your state."),
                (city, "Please enter your city."),
                (address1, "Please enter address line 1."),
                (address2, "Please enter address line 2."),
                (pincode, "Please enter your pincode.")
            ]
            
            for (value, message) in validations {
                if value.trimmingCharacters(in: .whitespaces).isEmpty {
                    UIAlertController.showAlert(title: "Error", message: message, viewController: self)
                    return
                }
            }

            // Save or update address object
            if let obj = objAddress {
                obj.strFirstName = firstName
                obj.strLastName = lastName
                obj.strEmail = email
                obj.intMobileNo = Int(mobile) ?? 0
                obj.intDob = Int(dob) ?? 0
                obj.strState = state
                obj.strCity = city
                obj.strAddressLine1 = address1
                obj.strAddressLine2 = address2
                obj.intPincode = Int(pincode) ?? 0
            } else {
                let newAddress = ClassAddress(
                    strFirstName: firstName,
                    strLastName: lastName,
                    strEmail: email,
                    intMobileNo: Int(mobile) ?? 0,
                    intDob: Int(dob) ?? 0,
                    strState: state,
                    strCity: city,
                    strAddressLine1: address1,
                    strAddressLine2: address2,
                    intPincode: Int(pincode) ?? 0
                )
                arrAddress.append(newAddress)
            }

            self.navigationController?.popViewController(animated: true)
    }
}
