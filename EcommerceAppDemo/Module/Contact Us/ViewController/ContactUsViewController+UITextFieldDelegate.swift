
import UIKit

extension ContactUsViewController : UITextFieldDelegate {
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if textField == txtContactName && textField.returnKeyType == .next {
            txtContactName.resignFirstResponder()
            txtContactEmail.becomeFirstResponder()
        }else if textField == txtContactEmail {
            txtContactEmail.resignFirstResponder()
        }
        return true
    }
}

extension ContactUsViewController : UITextViewDelegate{
    
    func textViewDidBeginEditing(_ textView: UITextView) {
        if textView.text == placeholderText {
            textView.text = ""
            textView.textColor = .black
        }
    }
    
    func textViewDidEndEditing(_ textView: UITextView) {
        if textView.text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            textView.text = placeholderText
            textView.textColor = .lightGray
        }
    }
}
