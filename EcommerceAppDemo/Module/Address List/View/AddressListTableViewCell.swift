//
//  AddressListTableViewCell.swift
//  EcommerceAppDemo
//
//  Created by Divyesh Rupapara on 18/07/25.
//

import UIKit

class AddressListTableViewCell: UITableViewCell {
    
    @IBOutlet weak var lblAddressIndex: UILabel!
    @IBOutlet weak var lblFirstName: UILabel!
    @IBOutlet weak var lblLastName: UILabel!
    @IBOutlet weak var lblEmail: UILabel!
    @IBOutlet weak var lblMobileNo: UILabel!
    @IBOutlet weak var lblDob: UILabel!
    @IBOutlet weak var lblState: UILabel!
    @IBOutlet weak var lblCity: UILabel!
    @IBOutlet weak var lblAddressLine1: UILabel!
    @IBOutlet weak var lblAddressLine2: UILabel!
    @IBOutlet weak var lblPincode: UILabel!
    @IBOutlet weak var btnEdit: UIButton!
    @IBOutlet weak var btnDelete: UIButton!
    var btnEditClick: (() -> Void)?
    var btnDeleteClick: (() -> Void)?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        viewStyle(textfield : [btnEdit, btnDelete])
        
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
        
    }
    
    func viewStyle(textfield: [UIView]){
        for item in textfield {
            item.viewStyle(cornerRadius: 8, borderWidth: 1, borderColor: .systemGray)
        }
    }
    
    @IBAction func btnEditClick(_ sender: Any) {
        
        btnEditClick?()
        
    }
    
    @IBAction func btnDeleteClick(_ sender: Any) {
        
        btnDeleteClick?()
        
    }
    
    func configureCellForAddress(address: ClassAddress) {
        
        self.lblFirstName.text = "First Name : \(address.strFirstName)"
        self.lblLastName.text = "Last Name : \(address.strLastName)"
        self.lblEmail.text = "Email : \(address.strEmail)"
        self.lblMobileNo.text = "Mobile No. : \(address.intMobileNo)"
        self.lblDob.text = "Age : \(address.intDob)"
        self.lblState.text = "State : \(address.strState)"
        self.lblCity.text = "City : \(address.strCity)"
        self.lblAddressLine1.text = "Address Line 1 : \(address.strAddressLine1)"
        self.lblAddressLine2.text = "Address Line 2 : \(address.strAddressLine2)"
        self.lblPincode.text = "Pincode : \(address.intPincode)"
    }
    
}
