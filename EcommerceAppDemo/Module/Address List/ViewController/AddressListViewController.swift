//
//  AddressListViewController.swift
//  EcommerceAppDemo
//
//  Created by Divyesh Rupapara on 18/07/25.
//

import UIKit

class AddressListViewController: UIViewController {
    
    @IBOutlet weak var lblNoItem: UILabel!
    @IBOutlet weak var tblAddressList: UITableView!
    @IBOutlet weak var btnAddNewAddress: UIButton!
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.title = "Address List"
        
        viewStyle(textfield: [btnAddNewAddress])
        
        tblAddressList.register(UINib(nibName: "AddressListTableViewCell", bundle : nil), forCellReuseIdentifier: "AddressListTableViewCell")
        
        
    }
    
    func viewStyle(textfield: [UIView]){
        for item in textfield {
            item.viewStyle(cornerRadius: 8, borderWidth: 1, borderColor: .systemGray)
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        tblAddressList.reloadData()
        self.lblNoItem.isHidden = !arrAddress.isEmpty
    }
    
    @IBAction func btnAddNewAddressClick(_ sender: Any) {
        let storyboard = UIStoryboard(name: "UserStoryboard", bundle: nil)
        if let pVC = storyboard.instantiateViewController(withIdentifier: "AddressViewController") as? AddressViewController {
            self.navigationController?.pushViewController(pVC, animated: true)
        }
    }
    
}
