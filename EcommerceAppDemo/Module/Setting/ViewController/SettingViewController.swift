//
//  SettingViewController.swift
//  EcommerceAppDemo
//
//  Created by Divyesh Rupapara on 11/07/25.
//

import UIKit

class SettingViewController: UIViewController {
    
    @IBOutlet weak var tblSetting: UITableView!
    var arrClassSettingSection : [ClassSettingSection] = []
    var arrSettingOption : [ClassSettingOption] = ClassSettingOption.addSettingOption()
    var arrProductList : [ProductModelClass] = []
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.title = "Settings"
        UITableView.appearance().sectionHeaderTopPadding = 0
        // Do any additional setup after loading the view.
        tblSetting.register(UINib(nibName: "SettingTableViewCell", bundle: nil), forCellReuseIdentifier: "SettingTableViewCell")
        
        arrClassSettingSection.append(ClassSettingSection(strSectionTitle: "User", arrClassSettingOption: arrSettingOption.filter{$0.strSettingType == .User}))
        arrClassSettingSection.append(ClassSettingSection(strSectionTitle: "Contact Us", arrClassSettingOption: arrSettingOption.filter{$0.strSettingType == .ContactUs}))
        arrClassSettingSection.append(ClassSettingSection(strSectionTitle: "Logout", arrClassSettingOption: arrSettingOption.filter{$0.strSettingType == .Logout}))
    }
}
