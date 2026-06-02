//
//  SignUpVC.swift
//  NMC
//
//  Created by Kalpit Rathod on 03/07/23.
//

import UIKit

class SignUpVC: UIViewController {

    @IBOutlet var tfEmail: UITextField!
    @IBOutlet var tfMobileNo: UITextField!
    @IBOutlet var tfFullName: UITextField!
    @IBOutlet var lblRegister: UILabel!

    var loginData: ModelLogin?
    var viewModel = LoginViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setData()
    }
    func setData() {
        if let data = self.loginData {
            if data.otpStatus == 1 {
                
                self.lblRegister.text = "Confirm"
                self.tfEmail.text = data.userEmail
                self.tfFullName.text = data.userName
                self.tfMobileNo.text = data.userID
                self.tfEmail.isEnabled = false
                self.tfEmail.alpha = 0.6
                self.tfMobileNo.isEnabled = false
                self.tfMobileNo.alpha = 0.6

            } else {
                
                self.tfEmail.isEnabled = true
                self.tfEmail.alpha = 1
                self.tfMobileNo.isEnabled = true
                self.tfMobileNo.alpha = 1
                self.lblRegister.text = "Register"
                
            }
        } else {
            self.tfEmail.isEnabled = true
            self.tfMobileNo.isEnabled = true
            self.lblRegister.text = "Register"

        }
    }
    
    @IBAction func clickLogin(_ sender: Any) {
        if let data = self.loginData {
            
            let loginStatus = data.loginStatus
//            let mobileNo = self.tfMobileNo.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
//            let userName = self.tfFullName.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
//            let email = self.tfEmail.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
            
            if loginStatus == 1 {
                let params = ["user_id": data.userID,
                              "id": data.id,
                              "user_name": self.tfFullName.text ?? "",
                              "user_email": data.userEmail,
                              "login_status": loginStatus,
                              "ulbid": 250,
                              "access_key": "123456789qwerty"] as [String : Any]
                self.viewModel.registerUser(with: params) { isSuccess in
                    if isSuccess {
                        presentToastViewController(message: "Please confirm your register details")

                        DispatchQueue.main.async {
                            guard let vc = Storyboard.main.viewController(viewControllerClass: LoginVC.self) else {
                                return
                            }
                            vc.otpView = true
                            vc.mobileNum = self.tfMobileNo.text ?? ""
                            self.navigationController?.pushViewController(vc, animated: true)

                        }
                    }
                }
            } else {
                let params = ["user_id": data.userID,
                              "user_name": self.tfFullName.text ?? "",
                              "id": data.id,
                              "user_email": data.userEmail,
                              "ulbid": 250,
                              "access_key": "123456789qwerty",
                              "login_status": ""] as [String : Any]
                self.viewModel.registerUser(with: params) { isSuccess in
                    if isSuccess {
                        guard let vc = Storyboard.main.viewController(viewControllerClass: LoginVC.self) else {
                            return
                        }
                        vc.otpView = true
                        self.navigationController?.pushViewController(vc, animated: true)
                    }
                }
            }
        }  else {
            let params = ["user_id": self.tfMobileNo.text ?? "",
                          "user_name": self.tfFullName.text ?? "",
//                          "id": data.id,
                          "user_email": self.tfEmail.text ?? "",
                          "ulbid": 250,
                          "access_key": "123456789qwerty",
                          "login_status": ""] as [String : Any]
            self.viewModel.registerUser(with: params) { isSuccess in
                if isSuccess {

                    DispatchQueue.main.async {
                        guard let vc = Storyboard.main.viewController(viewControllerClass: LoginVC.self) else {
                            return
                        }
                        vc.otpView = true
                        vc.mobileNum = self.tfMobileNo.text ?? ""
                        self.navigationController?.pushViewController(vc, animated: true)

                    }
                }
            }
        }
    }

}
