//
//  WebViewViewController+WKNavigationDelegate.swift
//  EcommerceAppDemo
//
//  Created by Divyesh Rupapara on 24/07/25.
//

import UIKit
import WebKit

extension WebViewViewController : WKNavigationDelegate {
    // Called when navigation starts
    func webView(_ webView: WKWebView, didStartProvisionalNavigation navigation: WKNavigation!) {
        indicatorLoadingWebView.startAnimating()
        indicatorLoadingWebView.isHidden = false
    }
    
    // Called when navigation finishes
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        indicatorLoadingWebView.stopAnimating()
        indicatorLoadingWebView.isHidden = true
    }
    
    // Called when navigation fails
    func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
        indicatorLoadingWebView.stopAnimating()
        indicatorLoadingWebView.isHidden = true
    }
}
