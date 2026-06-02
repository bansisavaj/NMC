//
//  OtherComplainsVC.swift
//  NMC
//
//  Created by bansi savaj on 11/07/23.
//

import UIKit

class OtherComplainsVC: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }

    @IBAction func btnBackAction(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    @IBAction func btnAppRelatedComplaintsAction(_ sender: UIButton) {
        guard let vc = Storyboard.main.viewController(viewControllerClass: AppReletedComplainVC.self) else {
            return
        }
        vc.typeID = "1"
        self.navigationController?.pushViewController(vc, animated: true)

    }
    @IBAction func btnWebsiteComplaintsAction(_ sender: UIButton) {
        guard let vc = Storyboard.main.viewController(viewControllerClass: AppReletedComplainVC.self) else {
            return
        }
        vc.typeID = "2"
        self.navigationController?.pushViewController(vc, animated: true)

    }

}
