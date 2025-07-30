
import UIKit

class LogInViewController: UIViewController {
    
    @IBOutlet weak var scrView: UIScrollView!
    @IBOutlet weak var txtEmail: UITextField!
    @IBOutlet weak var txtPassword: UITextField!
    @IBOutlet weak var btnForgetPassword: UIButton!
    @IBOutlet weak var btnLogIn: UIButton!
    @IBOutlet weak var btnRegister: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.navigationController?.isNavigationBarHidden = false
        self.navigationItem.hidesBackButton = true
        self.title = "Log in"
        
        setPadding(textfield: [txtEmail, txtPassword])
        
        viewStyle(textfield: [txtEmail, txtPassword, btnLogIn])
        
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
    
    @IBAction func btnForgetPasswordButton(_ sender: Any) {
    }
    
    @IBAction func tappedLogInButton(_ sender: Any){
        
        let email = txtEmail.text ?? ""
        let password = txtPassword.text ?? ""
        
        if email.isEmpty && password.isEmpty {
            UIAlertController.showAlert(title: "Missing Information", message: "Please enter both Email and Password.", viewController: self)
        } else if email.isEmpty {
            UIAlertController.showAlert(title: "Email Missing", message: "Please enter your Email.", viewController: self)
        } else if !isValidEmail(email) {
            UIAlertController.showAlert(title: "Invalid Email", message: "Please enter a valid Email address.", viewController: self)
        } else if password.isEmpty {
            UIAlertController.showAlert(title: "Password Missing", message: "Please enter your Password.", viewController: self)
        } else if !isValidPassword(password) {
            UIAlertController.showAlert(title: "Invalid Password", message: "Password must be at least 8 characters long and include uppercase, lowercase, number, and special character.", viewController: self)
        } else {
            //            UserDefaults.standard.set(true, forKey: "isLoggedin")
            //            UserDefaults.standard.synchronize()
            KeychainHelper.save(key: "isLoggedin", value: "true")
            
            let storyboard = UIStoryboard(name: "ProductStoryboard", bundle: nil)
            if let pVC = storyboard.instantiateViewController(withIdentifier: "ViewController") as? ViewController {
                self.navigationController?.pushViewController(pVC, animated: true)
            }
        }
    }
    
    @IBAction func btnRegisterButton(_ sender: Any) {
        
        let storyboard = UIStoryboard(name: "UserStoryboard", bundle: nil)
        if let pVC = storyboard.instantiateViewController(withIdentifier: "RegisterViewController") as? RegisterViewController {
            self.navigationController?.pushViewController(pVC, animated: true)
        }
    }
    
    @IBAction func btnForgetPasswordClick(_ sender: Any) {
        showAlert(title: "Forget Password", message: "Enter your email. We will send you a link to reset your password.")
    }
    
    func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        
        alert.addTextField { textField in
            textField.placeholder = "Enter email"
            textField.keyboardType = .default
        }
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: nil))
        
        alert.addAction(UIAlertAction(title: "Submit", style: .default, handler: { _ in
            
            if !self.isValidEmail(alert.textFields?.first?.text ?? ""){
                UIAlertController.showAlert(title: "Invalid Email", message: "Please enter a valid Email address.", viewController: self)
            }else {
                if let input = alert.textFields?.first?.text {
                    print("User input: \(input)")
                }
            }
        }))
        
        self.present(alert, animated: true)
    }
    
}
