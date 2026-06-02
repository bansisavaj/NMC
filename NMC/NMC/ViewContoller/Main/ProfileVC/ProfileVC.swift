//
//  ProfileVC.swift
//  NMC
//
//  Created by bansi savaj on 31/01/24.
//

import UIKit

class ProfileVC: UIViewController {

    @IBOutlet weak var imgProfile: UIImageView!
    @IBOutlet weak var txtFirstName: UITextField!
    @IBOutlet weak var txtMobileNumber: UITextField!
    @IBOutlet weak var txtEmailID: UITextField!
    @IBOutlet weak var txtAge: UITextField!
    @IBOutlet weak var txtAddress: UITextField!

    var viewModel = ProfileViewModel()

    override func viewDidLoad() {
        super.viewDidLoad()
        let params = ["ulbid": "250",
                      "u_id": CurrentUser.mobileNumber,
                      "access_key": "123456789qwerty",
                      "lang_id": 1,
        ] as [String : Any]

        self.viewModel.appUserProfile(with: params) { isStatus in
            if isStatus {
                self.txtFirstName.text = self.viewModel.profileData.userName
                self.txtAge.text = self.viewModel.profileData.age
                self.txtEmailID.text = self.viewModel.profileData.userEmail
                self.txtMobileNumber.text = self.viewModel.profileData.userMobile
                self.txtAddress.text = self.viewModel.profileData.address

            }
        }
    }

    @IBAction func btnUpdateAction(_ sender: UIButton) {

        if self.txtFirstName.text?.count == 0 {
            presentToastViewController(message: "First name should not be blank")

        } else if self.txtMobileNumber.text?.count == 0 {
            presentToastViewController(message: "Mobile number should not be blank")

        } else if self.txtAge.text?.count == 0 {
            presentToastViewController(message: "Age should not be blank")

        } else if self.txtAddress.text?.count == 0 {
            presentToastViewController(message: "Address should not be blank")

        } else if self.txtEmailID.text?.count == 0 {
            presentToastViewController(message: "Email should not be blank")

        } else {
            let params = ["ulbid": "250",
                          "user_name": self.txtFirstName.text ?? "",
                          "user_email": self.txtEmailID.text ?? "",
                          "access_key": "123456789qwerty",
                          "user_id": self.txtMobileNumber.text ?? "",
                          "age": self.txtAge.text ?? "",
                          "address": self.txtAddress.text ?? "",

            ] as [String : Any]
            self.viewModel.appRelatedComplain(with: params) { status in
                if status {
                    self.navigationController?.popViewController(animated: true)
                }
            }
        }
    }

    @IBAction func btnBackAction(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
}
