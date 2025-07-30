//
//  AddressListViewController+TableViewDelegate+TableViewDataSourceViewController.swift
//  EcommerceAppDemo
//
//  Created by Divyesh Rupapara on 18/07/25.
//

import UIKit

extension AddressListViewController : UITableViewDelegate {
    
}

extension AddressListViewController : UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return arrAddress.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell : AddressListTableViewCell = tableView.dequeueReusableCell(withIdentifier: "AddressListTableViewCell", for: indexPath) as! AddressListTableViewCell
        cell.lblAddressIndex.text = "Address : \(indexPath.row + 1)"
        cell.configureCellForAddress(address: arrAddress[indexPath.row])
        cell.btnEditClick = {
            let storyboard = UIStoryboard(name: "UserStoryboard", bundle: nil)
            if let pVC = storyboard.instantiateViewController(withIdentifier: "AddressViewController") as? AddressViewController {
                pVC.objAddress = arrAddress[indexPath.row]
                self.navigationController?.pushViewController(pVC, animated: true)
                
            }
            
        }
        
        cell.btnDeleteClick = {
            arrAddress.remove(at: indexPath.row)
            self.lblNoItem.isHidden = !arrAddress.isEmpty
            self.tblAddressList.reloadData()
        }
        
        return cell
    }
}
