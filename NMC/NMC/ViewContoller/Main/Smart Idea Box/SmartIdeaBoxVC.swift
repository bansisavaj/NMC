//
//  SmartIdeaBoxVC.swift
//  NMC
//
//  Created by Kalpit Rathod on 03/07/23.
//

import UIKit
import SwiftEntryKit

class SmartIdeaBoxVC: UIViewController {

    @IBOutlet var tvDesc: UITextView!
    @IBOutlet var tfSelectDepartment: UITextField!
    @IBOutlet var tfAdress: UITextField!
    @IBOutlet var tfEmail: UITextField!
    @IBOutlet var tfMobile: UITextField!
    @IBOutlet var tfName: UITextField!
    @IBOutlet var tvDescription: UITextView!

    var viewModel = SmartBoxViewModel()

    override func viewDidLoad() {
        super.viewDidLoad()
        let param = ["ulbid":"250",
                     "lang_id": CurrentUser.selectedLaungageID,
                     "access_key":"123456789qwerty"]
        self.viewModel.getDepartmentList(with: param) { status in
            if status {
            }
        }
    }
    override func viewDidDisappear(_ animated: Bool) {
        Utilities.hideProgress()
    }
    @IBAction func clickSelectDepartment(_ sender: Any) {
        guard let commonPopup = Storyboard.main.viewController(viewControllerClass: CommonPopUpVC.self) else {return}
        let attibutes = EKAttributes.InteractivePopupPreset(screenInteraction: .dismiss)
        view.endEditing(true)
        commonPopup.viewModel = self.viewModel
        commonPopup.delegate = self
        commonPopup.selectedPopupType = .department
        SwiftEntryKit.display(entry: commonPopup, using:  attibutes)
    }
    
    @IBAction func clickToSubmit(_ sender: UIButton) {
        self.validateFields()
    }
    func validateFields() {
        if self.tfName.text == "" {
            presentToastViewController(message: "Please enter name")

        } else if self.tfEmail.text == "" {
            presentToastViewController(message: "Please enter email")

        } else if self.tfAdress.text == "" {
            presentToastViewController(message: "Please enter address")

        } else if self.tfMobile.text == "" {
            presentToastViewController(message: "Please enter mobile")

        } else if self.tfSelectDepartment.text == "Select" {
            presentToastViewController(message: "Please select department")

        } else {
            let params = ["ulbid":"250",
                          "name": self.tfName.text ?? "",
                          "mobile": self.tfMobile.text ?? "",
                          "email": self.tfEmail.text ?? "",
                          "address": self.tfAdress.text ?? "",
                          "idea_desc": self.tvDescription.text ?? "",
                          "imei": CurrentUser.mobileNumber,
                          "access_key": "123456789qwerty"

            ]
            self.viewModel.getSmartBoxList(with: params) { status in
                if status {
                    self.navigationController?.popViewController(animated: true)
                }
            }
        }
    }
    
    @IBAction func clickBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
}
extension SmartIdeaBoxVC: SelectDepartmentDelegate {
    func selectDepartment(departmentList: DepartmentList) {
        self.tfSelectDepartment.text = departmentList.title
    }
    func selectZone(zoneData: ZoneData) {
        
    }
    func selectWard(wardData: WardData) {
        
    }
    func selectStreet(streetData: StreetData) {
    }
}
