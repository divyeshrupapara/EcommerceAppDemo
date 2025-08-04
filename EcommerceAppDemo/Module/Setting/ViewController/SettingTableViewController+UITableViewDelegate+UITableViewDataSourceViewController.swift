//
//  SettingTableViewController+UITableViewDelegate+UITableViewDataSourceViewController.swift
//  EcommerceAppDemo
//
//  Created by Divyesh Rupapara on 11/07/25.
//

import UIKit

extension SettingViewController : UITableViewDelegate {
    
}

extension SettingViewController : UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        let objSectionData = arrClassSettingSection[section]
        return objSectionData.arrClassSettingOption.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell : SettingTableViewCell = tableView.dequeueReusableCell(withIdentifier: "SettingTableViewCell", for: indexPath) as! SettingTableViewCell
        
        let sectionData = arrClassSettingSection[indexPath.section]
        let settingOption = sectionData.arrClassSettingOption[indexPath.row]
        cell.configureCell(settingOption: settingOption)
        
        return cell
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return arrClassSettingSection.count
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let width = tableView.bounds.width
        let view = UIView(frame: CGRect(x: 0, y: 0, width: width, height: 40))
        
        let lblHeaderName = UILabel(frame: CGRect(x: 16, y: 0, width: width-32, height: 40))
        lblHeaderName.text = arrClassSettingSection[section].strSectionTitle
        lblHeaderName.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        
        view.addSubview(lblHeaderName)
        return view
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 40
    }
    
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        return 0
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        let sectionData = arrClassSettingSection[indexPath.section]
        let settingOption = sectionData.arrClassSettingOption[indexPath.row]
        
        switch settingOption.intTAG {
        case 0 :
            
            let storyboard = UIStoryboard(name: "SettingStoryboard", bundle: nil)
            if let pVC = storyboard.instantiateViewController(withIdentifier: "WebViewViewController") as? WebViewViewController{
                pVC.objPageType = .AboutUs
                self.navigationController?.pushViewController(pVC, animated: true)
            }
        case 1 :
            
            let storyboard = UIStoryboard(name: "SettingStoryboard", bundle: nil)
            if let pVC = storyboard.instantiateViewController(withIdentifier: "WebViewViewController") as? WebViewViewController{
                pVC.objPageType = .PrivacyPolicy
                self.navigationController?.pushViewController(pVC, animated: true)
            }
        case 2 :
            
            let storyboard = UIStoryboard(name: "SettingStoryboard", bundle: nil)
            if let pVC = storyboard.instantiateViewController(withIdentifier: "WebViewViewController") as? WebViewViewController{
                pVC.objPageType = .TermsAndConditions
                self.navigationController?.pushViewController(pVC, animated: true)
            }
        case 3 :
            
            let storyboard = UIStoryboard(name: "SettingStoryboard", bundle: nil)
            if let pVC = storyboard.instantiateViewController(withIdentifier: "ContactUsViewController") as? ContactUsViewController{
                self.navigationController?.pushViewController(pVC, animated: true)
            }
        case 4 :
            
            let storyboard = UIStoryboard(name: "ProductStoryboard", bundle: nil)
            if let pVC = storyboard.instantiateViewController(withIdentifier: "ViewController") as? ViewController{
                pVC.arrProductData = app.arrWishList
                pVC.arrProductDataFilter = app.arrWishList
                pVC.objNavigateWishlist = .Wishlist
                
                self.navigationController?.pushViewController(pVC, animated: true)
            }
        case 5 :
            
            let storyboard = UIStoryboard(name: "UserStoryboard", bundle: nil)
            if let pVC = storyboard.instantiateViewController(withIdentifier: "RegisterViewController") as? RegisterViewController{
                pVC.objNavigateEditProfile = .EditProfile
                self.navigationController?.pushViewController(pVC, animated: true)
            }
        case 6 :
            //            UserDefaults.standard.removeObject(forKey: "isLoggedin")
            //            UserDefaults.standard.synchronize()
            KeychainHelper.delete(key: "isLoggedin")
            
            showAlert(title: "Log Out", message: "Are you sure you want to log out?")
            
        default :
            break
            
        }
    }
    
    func showAlert(title: String, message: String) {
        
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .default, handler: {_ in
            
        }))
        
        alert.addAction(UIAlertAction(title: "Log Out", style: .destructive, handler: {_ in
            
            let storyboard = UIStoryboard(name: "UserStoryboard", bundle: nil)
            if let pVC = storyboard.instantiateViewController(withIdentifier: "LogInViewController") as? LogInViewController{
                self.navigationController?.pushViewController(pVC, animated: true)
            }
            
        }))
        
        self.present(alert, animated: true)
    }
    
}

enum PageType {
    case PrivacyPolicy
    case TermsAndConditions
    case AboutUs
    case Wishlist
    case EditProfile
    case ProductList
    case Register
}
