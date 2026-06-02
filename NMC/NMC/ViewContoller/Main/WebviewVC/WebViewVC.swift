//
//  WebViewVC.swift
//  NMC
//
//  Created by bansi savaj on 11/07/23.
//

import UIKit
import WebKit

class WebViewVC: UIViewController {

    @IBOutlet var webView: WKWebView!
    
    @IBOutlet weak var lblTitle: UILabel!

    var url: String = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.loadWebView()

        self.lblTitle.text = ""
        if url == "https://rtionline.maharashtra.gov.in" {
            self.lblTitle.text = "RTI"
        }
    }
    override func viewDidDisappear(_ animated: Bool) {
        Utilities.hideProgress()
    }
    
    func loadWebView() {
        showActivityIndicator(show: true)
        let link = URL(string: self.url)!
        webView.uiDelegate = self
        webView.navigationDelegate = self
        webView.allowsBackForwardNavigationGestures = true

        let request = URLRequest(url: link)
        webView.load(request)
        
    }
    func showActivityIndicator(show: Bool) {
        if show {
            Utilities.showProgress()
        } else {
            Utilities.hideProgress()
        }
    }
    @IBAction func btnBackAction(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
}
extension WebViewVC: WKUIDelegate, WKNavigationDelegate {
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        showActivityIndicator(show: false)
    }
}
