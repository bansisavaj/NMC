//
//  PayyourDuesVC.swift
//  NMC
//
//  Created by Kalpit Rathod on 30/06/23.
//

import UIKit

class PayyourDuesVC: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

    }

    @IBAction func clickPropertyTax(_ sender: UIButton) {
        self.showLinksClicked(url: "https://geocivicnmcapp.nmcptax.com/CitizenServices/CitizenTax/index.html")
    }
    
    @IBAction func clickWater(_ sender: UIButton) {
        self.showLinksClicked(url: "https://portal.ocwindia.com/irj/go/km/docs/internet/webpage/pages/OrangeCity.html")
    }
    
    @IBAction func clickOtherTax(_ sender: UIButton) {
        self.showLinksClicked(url: "http://www.lbtnagpur.com:8080/UserInterfaces-war/")
    }
    
    @IBAction func clickBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    func showLinksClicked(url: String) {
//        guard let vc = Storyboard.main.viewController(viewControllerClass: WebViewVC.self) else {
//            return
//        }
//        vc.url = url
//        self.navigationController?.pushViewController(vc, animated: true)
        let url = URL(string: url)
        UIApplication.shared.openURL(url!)

    }
}
