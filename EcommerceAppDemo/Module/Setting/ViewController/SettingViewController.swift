//
//  SettingViewController.swift
//  EcommerceAppDemo
//
//  Created by Divyesh Rupapara on 11/07/25.
//

import UIKit
import CoreData

class SettingViewController: UIViewController {
    
    @IBOutlet weak var tblSetting: UITableView!
    var arrClassSettingSection : [ClassSettingSection] = []
    var arrSettingOption : [ClassSettingOption] = ClassSettingOption.addSettingOption()
    var arrProductList : [ProductModelClass] = []
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.title = "Settings"
        UITableView.appearance().sectionHeaderTopPadding = 0

        tblSetting.register(UINib(nibName: "SettingTableViewCell", bundle: nil), forCellReuseIdentifier: "SettingTableViewCell")
        
        arrClassSettingSection.append(ClassSettingSection(strSectionTitle: "User", arrClassSettingOption: arrSettingOption.filter{$0.strSettingType == .User}))
        arrClassSettingSection.append(ClassSettingSection(strSectionTitle: "Contact Us", arrClassSettingOption: arrSettingOption.filter{$0.strSettingType == .ContactUs}))
        arrClassSettingSection.append(ClassSettingSection(strSectionTitle: "Logout", arrClassSettingOption: arrSettingOption.filter{$0.strSettingType == .Logout}))
    }
    
    override func viewWillAppear(_ animated: Bool) {
        if !isUserLoggedIn() {
            arrClassSettingSection.removeAll { section in
                       section.arrClassSettingOption.contains(where: { $0.intTAG == 6 })
                   }
        } else {
           
            let alreadyHasLogout = arrClassSettingSection.contains{
                $0.arrClassSettingOption.contains{$0.intTAG == 6}
            }
            
                if !alreadyHasLogout {
                    let logoutOption = ClassSettingOption(strSettingTitle: "Logout",intTAG: 6,strSettingImg: "")
                    let logoutsection = ClassSettingSection(strSectionTitle: "Logout", arrClassSettingOption: [logoutOption])
                    arrClassSettingSection.append(
                        logoutsection
                    )
                }
        }

        tblSetting.reloadData()

        if isUserLoggedIn(), let image = fetchUserProfileImage() {
            let resizedImage =
                image
                .resize(to: CGSize(width: 50, height: 50))?
                .circleMasked()

            let imageView = UIImageView(image: resizedImage)
            imageView.contentMode = .scaleAspectFit
            imageView.clipsToBounds = true
            imageView.isUserInteractionEnabled = true

            let tapGesture = UITapGestureRecognizer(
                target: self,
                action: #selector(showUserProfile)
            )
            imageView.addGestureRecognizer(tapGesture)

            let barButtonItem = UIBarButtonItem(customView: imageView)
            navigationItem.rightBarButtonItem = barButtonItem

        } else {
            navigationItem.rightBarButtonItem = UIBarButtonItem(
                title: "Login",
                style: .plain,
                target: self,
                action: #selector(showLoginScreen)
            )
        }
    }
    
    func fetchUserProfileImage() -> UIImage? {
        guard let appdelegate = UIApplication.shared.delegate as? AppDelegate
        else { return nil }

        guard let email = KeychainHelper.get(key: "LoggedInUserEmail") else {
            return nil
        }
        //        print("email ",email)

        let context = appdelegate.persistentContainer.viewContext

        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "User")
        fetchRequest.predicate = NSPredicate(format: "email == %@", email)

        do {
            let users = try context.fetch(fetchRequest)
            if let user = users.first,
                let imageData = user.value(forKey: "profileImage") as? Data
            {
                print("email and imageData \(email) :  \(imageData)")
                return UIImage(data: imageData)
            }

        } catch {
            print("Faile to fetch user image: \(error)")
        }
        return nil
    }
    
    @objc func showUserProfile() {
    }

    @objc func showLoginScreen() {
        let storyboard = UIStoryboard(name: "UserStoryboard", bundle: nil)
        if let loginVC = storyboard.instantiateViewController(
            withIdentifier: "LogInViewController"
        ) as? LogInViewController {
            self.navigationController?.pushViewController(
                loginVC,
                animated: true
            )
        }
    }

    func isUserLoggedIn() -> Bool {
        let status = KeychainHelper.get(key: "isLoggedin")
        return status == "true"
    }
}

extension UIImage {
    func resize(to size: CGSize) -> UIImage? {
        UIGraphicsBeginImageContextWithOptions(size, false, 0.0)
        self.draw(in: CGRect(origin: .zero, size: size))
        let resized = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        return resized
    }

    func circleMasked() -> UIImage? {
        let minEdge = min(size.width, size.height)
        let squareSize = CGSize(width: minEdge, height: minEdge)
        let rect = CGRect(origin: .zero, size: squareSize)

        UIGraphicsBeginImageContextWithOptions(squareSize, false, scale)
        UIBezierPath(ovalIn: rect).addClip()
        draw(in: rect)

        let result = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        return result
    }
}
