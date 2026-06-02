//
//  LoginVC.swift
//  NMC
//
//  Created by Kalpit Rathod on 28/06/23.
//

import UIKit

extension UIView {
   func roundCorners(corners: UIRectCorner, radius: CGFloat) {
        let path = UIBezierPath(roundedRect: bounds, byRoundingCorners: corners, cornerRadii: CGSize(width: radius, height: radius))
        let mask = CAShapeLayer()
        mask.path = path.cgPath
        layer.mask = mask
    }
}

class LoginVC: UIViewController {
    //MARK: - Outlet
    @IBOutlet var OTPFeild: OTPFieldView!
    @IBOutlet var viewSubmit: UIView!
    @IBOutlet var viewOTP: UIView!
    @IBOutlet var tfMobileNo: UITextField!
    @IBOutlet var viewSendOTP: UIViewX!
    @IBOutlet var vwEnterMobileNo: UIView!
    
    @IBOutlet weak var viewBG: UIView!
    
    var OTP: String = ""
    let loginViewModel = LoginViewModel()
    var otpView: Bool = false
    var mobileNum = ""

    //MARK: - LifeCycle
    override func viewDidLoad() {
        super.viewDidLoad()
        CurrentUser.setselectedLaungageID("1")
        DispatchQueue.main.async {
            self.viewBG.roundCorners(corners: [.bottomLeft, .bottomRight], radius: 10)
        }
    }
    override func viewDidAppear(_ animated: Bool) {
        tfMobileNo.becomeFirstResponder()

    }
    override func viewWillAppear(_ animated: Bool) {
        if self.otpView {
            self.vwEnterMobileNo.isHidden = true
            self.viewSendOTP.isHidden = true
            self.viewOTP.isHidden = false
            self.viewSubmit.isHidden = false
            self.setupOtpView()
            self.tfMobileNo.text = mobileNum
        }
    }
    func setupOtpView(){
        self.OTPFeild.fieldsCount = 4
        self.OTPFeild.fieldBorderWidth = 2
        self.OTPFeild.filledBackgroundColor = .white
        self.OTPFeild.defaultBorderColor = .white
        self.OTPFeild.defaultBackgroundColor = .white
        self.OTPFeild.filledBorderColor = .white
        self.OTPFeild.cursorColor = .black
        self.OTPFeild.displayType = .roundedCorner
        self.OTPFeild.fieldSize = 50
        self.OTPFeild.separatorSpace = 20
        self.OTPFeild.shouldAllowIntermediateEditing = false
        self.OTPFeild.delegate = self
        self.OTPFeild.initializeUI()
    }
    
    //MARK: - Action
    @IBAction func clickToResend(_ sender: UIButton) {
        guard let num = self.tfMobileNo.text else {
            presentToastViewController(message: "Please enter valid mobile no")
            return

        }
        
        let params = ["user_id" : num,
                      "ulbid": 250,
                      "access_key": "123456789qwerty"] as [String : Any]

        self.loginViewModel.generateOTP(with: params) { isSuccess in
            CurrentUser.setMobileNumber(num)
        }
    }
    
    @IBAction func ClickToSubmit(_ sender: UIButton) {
        if OTP == "" {
            presentToastViewController(message: "Please enter otp.")
            return

        }
                
        guard let num = self.tfMobileNo.text else {
            presentToastViewController(message: "Please enter valid mobile no")
            return

        }
        
        let params = ["user_id" : num,
                      "ulbid": 250,
                      "otp": self.OTP,
                      "emailotp": self.OTP,
                      "access_key": "123456789qwerty"] as [String : Any]
        self.loginViewModel.verifyOTP(with: params) { isSuccess in
            if isSuccess {
                CurrentUser.setUserLogin(true)
                CurrentUser.setMobileNumber(num)
                guard let vc = Storyboard.main.viewController(viewControllerClass: MainVC.self) else {
                    return
                }
                self.navigationController?.pushViewController(vc, animated: true)

            }
        }

    }
    
    @IBAction func clickToSendOTP(_ sender: UIButton) {
//        guard let mobileNO = self.tfMobileNo.text , mobileNO.isValidContact else {
        //            presentToastViewController(message: "Enter Valid Mobile No")
        //            return
        //        }
        if self.tfMobileNo.text == "" {
            presentToastViewController(message: "Please enter mobile number.")
            return

        }
        guard let num = self.tfMobileNo.text else {
            presentToastViewController(message: "Please enter valid mobile no")
            return

        }
        
        let params = ["user_id" : num,
                      "ulbid": 250,
                      "access_key": "123456789qwerty"] as [String : Any]

        self.loginViewModel.generateOTP(with: params) { isSuccess in
            if isSuccess {
                
                if self.loginViewModel.loginModel.statusCode == 200 {
                    presentToastViewController(message: "OTP sent to your mobile number")

                    self.vwEnterMobileNo.isHidden = true
                    self.viewSendOTP.isHidden = true
                    self.viewOTP.isHidden = false
                    self.viewSubmit.isHidden = false
                    self.setupOtpView()
                    CurrentUser.setLoginData(self.loginViewModel.loginModel)
                } else if self.loginViewModel.loginModel.statusCode == 102 {
                    
                    if self.loginViewModel.loginModel.loginStatus == 1 {
                        if self.loginViewModel.loginModel.loginStatus == 1 {
                            guard let vc = Storyboard.main.viewController(viewControllerClass: SignUpVC.self) else {
                                return
                            }
                            vc.loginData = self.loginViewModel.loginModel
                            self.navigationController?.pushViewController(vc, animated: true)
                        }
                    }
                } else {
                    guard let vc = Storyboard.main.viewController(viewControllerClass: SignUpVC.self) else {
                        return
                    }
                    vc.loginData = self.loginViewModel.loginModel
                    self.navigationController?.pushViewController(vc, animated: true)
                }
                
            } else {
                guard let vc = Storyboard.main.viewController(viewControllerClass: SignUpVC.self) else {
                    return
                }
                vc.loginData = self.loginViewModel.loginModel
                self.navigationController?.pushViewController(vc, animated: true)
                
            }
        }
    }
}

//MARK:- OTPFieldViewDelegate
extension LoginVC : OTPFieldViewDelegate {
    func hasEnteredAllOTP(hasEnteredAll hasEntered: Bool) -> Bool {
//        print("Has entered all OTP? \(hasEntered)")
//        self.enterdAllOTP = hasEntered
//        let params = [Params.otp: self.OTP, Params.mobile: self.mobileNO]
//        if hasEntered {
//            self.otpModel.verifyOTP(with: params) { status, isExist in
//                if status{
//                    self.viewSucsss.isHidden = false
//                    self.imgGIF.image = UIImage.gif(name: "Sucess")
//                    self.isExist = (isExist == "yes") ? true : false
//                }
//            }
//        }
        return false
    }
    
    func shouldBecomeFirstResponderForOTP(otpTextFieldIndex index: Int) -> Bool {
        return true
    }
    
    func enteredOTP(otp otpString: String) {
        print("OTPString: \(otpString)")
        self.OTP = otpString
    }
}
