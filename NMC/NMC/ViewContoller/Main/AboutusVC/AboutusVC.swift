//
//  AboutusVC.swift
//  NMC
//
//  Created by Kalpit Rathod on 30/06/23.
//

import UIKit

class AboutusVC: UIViewController {

    @IBOutlet var lbl: UILabel!
    
    let aboutViewModel = AboutUsViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let params = ["ulbid":"250",
                      "lang_id": CurrentUser.selectedLaungageID,
                      "access_key": "123456789qwerty"]
        aboutViewModel.getAboutUs(with: params) { status in
            if status {
                self.lbl.text = self.aboutViewModel.modelAboutUs.institutionalStructure + "\n" + self.aboutViewModel.modelAboutUs.administrativeStructure
            }
            
        }
    }
    
    @IBAction func clickBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }

}
