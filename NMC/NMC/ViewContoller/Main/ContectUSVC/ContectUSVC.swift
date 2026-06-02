//
//  ContectUSVC.swift
//  NMC
//
//  Created by Kalpit Rathod on 03/07/23.
//

import UIKit

class ContectUSVC: UIViewController {
    @IBOutlet var lblAdress: UILabel!
    
    @IBOutlet var lblEmail: UILabel!
    @IBOutlet var lblLendLiineNi: UILabel!
    @IBOutlet var lblContectNo: UILabel!
    
    let viewModel = ContactUsViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()

        let params = ["ulbid": "250",
                      "lang_id": CurrentUser.selectedLaungageID,
                      "access_key": "123456789qwerty"]
        self.viewModel.getContactDetails(with: params) { status in
            if status {
                self.lblEmail.text = self.viewModel.contactDetails.email
                self.lblAdress.text = self.viewModel.contactDetails.address
                self.lblContectNo.text = self.viewModel.contactDetails.mobile
                self.lblLendLiineNi.text = self.viewModel.contactDetails.telephone
            }
            
        }
        
    }
    

    @IBAction func clickToZoneLOfficer(_ sender: UIButton) {
        guard let vc = Storyboard.main.viewController(viewControllerClass: AdministrativeWingDetailVC.self) else {
            return
        }
        self.navigationController?.pushViewController(vc, animated: true)

    }
    
    @IBAction func clickBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }

}
