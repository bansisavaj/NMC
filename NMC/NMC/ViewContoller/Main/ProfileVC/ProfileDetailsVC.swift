//
//  ProfileDetailsVC.swift
//  NMC
//
//  Created by bansi savaj on 31/01/24.
//

import UIKit

class ProfileDetailsVC: UIViewController {

    @IBOutlet var lblUserName: UILabel!
    @IBOutlet var lblEmail: UILabel!
    @IBOutlet var lblMobile: UILabel!
    @IBOutlet var lblAge: UILabel!
    @IBOutlet var lblAddress: UILabel!

    let viewModel = ProfileViewModel()

    override func viewDidLoad() {
        super.viewDidLoad()

    }
    override func viewWillAppear(_ animated: Bool) {

        let params = ["ulbid": "250",
                      "u_id": CurrentUser.mobileNumber,
                      "access_key": "123456789qwerty",
                      "lang_id": 1,
        ] as [String : Any]

        self.viewModel.appUserProfile(with: params) { isStatus in
            if isStatus {
                self.lblUserName.text = self.viewModel.profileData.userName
                self.lblAge.text = self.viewModel.profileData.age
                self.lblMobile.text = self.viewModel.profileData.userEmail
                self.lblEmail.text = self.viewModel.profileData.userMobile
                self.lblAddress.text = self.viewModel.profileData.address

            }
        }
    }
    override func viewDidDisappear(_ animated: Bool) {
        Utilities.hideProgress()
    }
    @IBAction func btnBackAction() {
        self.navigationController?.popViewController(animated: true)
    }

    @IBAction func btnUpdateProfile() {
        guard let vc = Storyboard.main.viewController(viewControllerClass: ProfileVC.self) else {
            return
        }
        self.navigationController?.pushViewController(vc, animated: true)
    }
}
