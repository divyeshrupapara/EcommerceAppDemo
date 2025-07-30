//
//  SettingTableViewCell.swift
//  EcommerceAppDemo
//
//  Created by Divyesh Rupapara on 11/07/25.
//

import UIKit

class SettingTableViewCell: UITableViewCell {
    
    @IBOutlet weak var lblSettingName: UILabel!
    
    @IBOutlet weak var imgSettingIcon: UIImageView!
    @IBOutlet weak var switchPushNotification: UISwitch!
    override func awakeFromNib() {
        super.awakeFromNib()
        
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
    }
    
    @IBAction func switchPushNotificationClick(_ sender: Any) {
        
    }
    
    func configureCell(settingOption: ClassSettingOption) {
        lblSettingName.text = settingOption.strSettingTitle
        imgSettingIcon.image = UIImage(systemName: settingOption.strSettingImg)
        switchPushNotification.isHidden = settingOption.intTAG != 8
    }
    
}
