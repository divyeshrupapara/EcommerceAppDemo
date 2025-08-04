
import UIKit
import CoreData

class RegisterViewController: UIViewController {
    
    @IBOutlet weak var imgProfile: UIImageView!
    @IBOutlet weak var viewForDob: UIView!
    @IBOutlet weak var lblDob: UILabel!
    @IBOutlet weak var txtUserName: UITextField!
    @IBOutlet weak var txtEmail: UITextField!
    @IBOutlet weak var txtPassword: UITextField!
    @IBOutlet weak var txtConfirmPassword: UITextField!
    @IBOutlet weak var btnRegisterSubmit: UIButton!
    @IBOutlet weak var btnDob: UIButton!
    
    var objNavigateEditProfile : PageType = .Register
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if objNavigateEditProfile == .EditProfile{
            self.title = "Edit Profile"
            btnRegisterSubmit.setTitle("Edit Profile", for: .normal)
        } else {
            self.title = "Register"
            self.navigationItem.hidesBackButton = false
            self.navigationController?.isNavigationBarHidden = false
            btnRegisterSubmit.setTitle("Register", for: .normal)
        }
        
        let imgPicker = UITapGestureRecognizer(target: self, action: #selector(imgTap))
        imgProfile.addGestureRecognizer(imgPicker)
        
        setPadding(textfield: [txtUserName, txtEmail, txtPassword, txtConfirmPassword])
        
        viewStyle(textfield: [txtUserName, txtEmail, txtPassword, txtConfirmPassword, viewForDob, btnRegisterSubmit])
        
        imgProfile.viewStyle(cornerRadius: imgProfile.frame.size.width/2, borderWidth: 1, borderColor: .systemGray)
        
        lblDob.textColor = .lightGray
    }
    
    @objc func imgTap() {
        let pickerController = UIImagePickerController()
        pickerController.delegate = self
        pickerController.allowsEditing = true
        present(pickerController, animated: true)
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
    
    func isValidEmail(_ email: String) -> Bool {
        let emailRegex = "^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$"
        let emailTest = NSPredicate(format:"SELF MATCHES %@", emailRegex)
        return emailTest.evaluate(with: email)
    }
    
    func isValidPassword(_ password: String) -> Bool {
        let passwordRegex = "^(?=.*[a-z])(?=.*[A-Z])(?=.*\\d)(?=.*[@$!%*?&])[A-Za-z\\d@$!%*?&]{8,}$"
        let passwordTest = NSPredicate(format: "SELF MATCHES %@", passwordRegex)
        return passwordTest.evaluate(with: password)
    }
    
    @IBAction func btnDobClick(_ sender: Any) {
        
        let datePicker = UIDatePicker()
                   datePicker.datePickerMode = .date
                   datePicker.maximumDate = Date()
                   datePicker.preferredDatePickerStyle = .wheels
              let alert = UIAlertController(title: "Select Date of Birth", message: "\n\n\n\n\n\n\n\n\n", preferredStyle: .actionSheet)
                 alert.isModalInPresentation = true
                 datePicker.frame = CGRect(x: 0, y: 30, width: alert.view.bounds.width - 20, height: 200)
                 alert.view.addSubview(datePicker)
                 let ok = UIAlertAction(title: "Done", style: .default) { _ in
                     let formatter = DateFormatter()
                     formatter.dateFormat = "dd-MM-yyyy"
                     self.lblDob.textColor = .primaryText
                     self.lblDob.text = formatter.string(from: datePicker.date)
                 }
                 let cancel = UIAlertAction(title: "Cancel", style: .cancel, handler: nil)
                 alert.addAction(ok)
                 alert.addAction(cancel)
                 self.present(alert, animated: true, completion: nil)
    }
    
    @IBAction func submitButtonTapped(_ sender: Any) {
        
        let username = txtUserName.text ?? ""
        let email = txtEmail.text ?? ""
        let password = txtPassword.text ?? ""
        let confirmpassword = txtConfirmPassword.text ?? ""
        
        if email.isEmpty && password.isEmpty && confirmpassword.isEmpty && username.isEmpty {
            UIAlertController.showAlert(title: "Missing Info", message: "Please enter your username email password and confirm password.", viewController : self)
        } else if password.isEmpty && confirmpassword.isEmpty && username.isEmpty {
            UIAlertController.showAlert(title: "Missing Info", message: "Please enter your username password and confirm password.", viewController : self)
        } else if email.isEmpty  && confirmpassword.isEmpty && username.isEmpty {
            UIAlertController.showAlert(title: "Missing Info", message: "Please enter your username email and confirmpassword .", viewController : self)
        } else if email.isEmpty && password.isEmpty  && username.isEmpty {
            UIAlertController.showAlert(title: "Missing Info", message: "Please enter your username email and password.", viewController : self)
        } else if email.isEmpty && password.isEmpty && confirmpassword.isEmpty  {
            UIAlertController.showAlert(title: "Missing Info", message: "Please enter your email password and confirmpassword.", viewController : self)
        } else if username.isEmpty && email.isEmpty  {
            UIAlertController.showAlert(title: "Missing Info", message: "Please enter your  username and email. ", viewController : self)
        } else if username.isEmpty && password.isEmpty  {
            UIAlertController.showAlert(title: "Missing Info", message: "Please enter your  username and password. ", viewController : self)
        } else if username.isEmpty && confirmpassword.isEmpty  {
            UIAlertController.showAlert(title: "Missing Info", message: "Please enter your  username and confirmpassword. ", viewController : self)
        } else if email.isEmpty && password.isEmpty  {
            UIAlertController.showAlert(title: "Missing Info", message: "Please enter your  email and password. ", viewController : self)
        } else if email.isEmpty && confirmpassword.isEmpty  {
            UIAlertController.showAlert(title: "Missing Info", message: "Please enter your  email and confirmpassword. ", viewController : self)
        } else if password.isEmpty && confirmpassword.isEmpty  {
            UIAlertController.showAlert(title: "Missing Info", message: "Please enter your  password and confirmpassword. ", viewController : self)
        } else if username.isEmpty  {
            UIAlertController.showAlert(title: "UserName Is Missing", message: "Please enter your username", viewController : self)
        } else if confirmpassword.isEmpty {
            UIAlertController.showAlert(title: "Confirm Password Is Missing", message: "Please enter your confirmpassword", viewController : self)
        } else if email.isEmpty {
            UIAlertController.showAlert(title: "Email Is Missing", message: "Please enter your email", viewController : self)
        } else if !isValidEmail(email) {
            UIAlertController.showAlert(title: "Invalid Email", message: "Please enter a valid Email address.", viewController : self)
        } else if password.isEmpty {
            UIAlertController.showAlert(title: "Password is Missing", message: "Please enter your password", viewController : self)
        } else if !isValidPassword(password) {
            UIAlertController.showAlert(title: "Invalid Password", message: "Password must be at least 8 characters long and include uppercase, lowercase, number, and special character.", viewController : self)
        } else{
            
            if confirmpassword != password {
                UIAlertController.showAlert(title: "Passwords Do Not Match", message: "The password and confirm password fields must be the same. Please try again.", viewController : self)
            } else {
                
                guard let appDelegate = UIApplication.shared.delegate as? AppDelegate else { return }
                let context = appDelegate.persistentContainer.viewContext
                
                let fetchRequest = NSFetchRequest<NSFetchRequestResult>(entityName: "User")
                fetchRequest.predicate = NSPredicate(format: "email == %@", email)
                
                do {
                    let existingUsers = try context.fetch(fetchRequest)
                    if !existingUsers.isEmpty {
                        UIAlertController.showAlert(title: "Email Exists", message: "This email is already registered.", viewController: self)
                        return
                    }
                } catch {
                    print(" Error checking existing email: \(error)")
                }
                
                let user = NSEntityDescription.insertNewObject(forEntityName: "User", into: context)
                
                user.setValue(username, forKey: "username")
                user.setValue(email, forKey: "email")
                user.setValue(password, forKey: "password")
                user.setValue(lblDob.text ?? "", forKey: "dob")
                
                if let image = imgProfile.image, let imageData = image.jpegData(compressionQuality: 0.8) {
                    user.setValue(imageData, forKey: "profileImage")
                }
                
                do {
                    try context.save()
                    print("User registered successfully with image.")
                } catch {
                    print("Failed to save user: \(error.localizedDescription)")
                    UIAlertController.showAlert(title: "Error", message: "Something went wrong while saving.", viewController: self)
                }
                
                let storyboard = UIStoryboard(name: "ProductStoryboard", bundle: nil)
                if let pVC = storyboard.instantiateViewController(withIdentifier: "ViewController") as? ViewController {
                    self.navigationController?.pushViewController(pVC, animated: true)
                }
            }
        }        
    }
}
