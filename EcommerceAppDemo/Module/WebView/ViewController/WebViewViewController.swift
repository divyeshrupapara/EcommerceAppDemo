
import UIKit
import WebKit

class WebViewViewController: UIViewController {
    
    @IBOutlet weak var webView: WKWebView!
    @IBOutlet weak var indicatorLoadingWebView: UIActivityIndicatorView!
    
    var objPageType: PageType = .AboutUs
    override func viewDidLoad() {
        super.viewDidLoad()
        
        webView.navigationDelegate = self
        
        if objPageType == .AboutUs {
            self.title = "About Us"
            if let url = URL(string: "https://corporate.flipkart.net/about-us") {
                let request = URLRequest(url: url)
                webView.load(request)
            }
        } else if objPageType == .PrivacyPolicy {
            self.title = "Privacy Policy"
            if let url = URL(string: "https://www.flipkart.com/pages/privacypolicy?otracker=footer_navlinks") {
                let request = URLRequest(url: url)
                webView.load(request)
            }
        } else if objPageType == .TermsAndConditions {
            self.title = "Terms and Conditions"
            if let url = URL(string: "https://www.flipkart.com/pages/terms?otracker=footer_navlinks") {
                let request = URLRequest(url: url)
                webView.load(request)
            }
        }
    }
    
}
