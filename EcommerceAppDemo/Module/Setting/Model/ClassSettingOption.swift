//
//  ClassSettingOption.swift
//  EcommerceAppDemo
//
//  Created by Divyesh Rupapara on 11/07/25.
//

import Foundation
import UIKit

class ClassSettingOption: NSObject {
    var strSettingTitle: String = ""
    var intTAG: Int = 0
    var strSettingImg : String = ""
    var strSettingType : settingType = .User
    
    init(strSettingTitle: String, intTAG: Int, strSettingImg: String = "", strSettingType: settingType = .User) {
        self.strSettingTitle = strSettingTitle
        self.intTAG = intTAG
        self.strSettingImg = strSettingImg
        self.strSettingType = strSettingType
    }
    
    class func addSettingOption() -> [ClassSettingOption] {
        return [ ClassSettingOption(strSettingTitle: "Push Notification", intTAG: 8, strSettingImg: "bell.badge"),
                 ClassSettingOption(strSettingTitle: "About Us", intTAG: 0, strSettingImg: "info.circle", strSettingType: .ContactUs),
                 ClassSettingOption(strSettingTitle: "Privacy Policy", intTAG: 1, strSettingImg: "lock.shield", strSettingType: .ContactUs),
                 ClassSettingOption(strSettingTitle: "Terms & Conditions", intTAG: 2, strSettingImg: "doc.plaintext", strSettingType: .ContactUs),
                 ClassSettingOption(strSettingTitle: "Contact Us", intTAG: 3, strSettingImg: "phone", strSettingType: .ContactUs),
                 ClassSettingOption(strSettingTitle: "Wishlist", intTAG: 4, strSettingImg: "heart"),
                 ClassSettingOption(strSettingTitle: "Edit Profile", intTAG: 5, strSettingImg: "person.crop.circle"),
                 ClassSettingOption(strSettingTitle: "Logout", intTAG: 6, strSettingImg: "arrow.backward.square", strSettingType: .Logout)
        ]
    }
    
    func printData() -> String{
        return strSettingTitle
    }
}

enum settingType : String {
    case User = "User"
    case ContactUs = "Contact Us"
    case Logout = "Logout"
}

class ClassSettingSection : NSObject{
    var strSectionTitle : String = ""
    var arrClassSettingOption : [ClassSettingOption] = []
    
    init(strSectionTitle : String, arrClassSettingOption : [ClassSettingOption]){
        self.strSectionTitle = strSectionTitle
        self.arrClassSettingOption = arrClassSettingOption
    }
}

struct SettingOption {
    var title: String
    var intTag: Int = 6
}
