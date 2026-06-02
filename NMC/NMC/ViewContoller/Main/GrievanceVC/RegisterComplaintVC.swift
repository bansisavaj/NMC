//
//  RegisterComplaintVC.swift
//  NMC
//
//  Created by Kalpit Rathod on 04/07/23.
//

import UIKit
import SwiftEntryKit
import CoreLocation

var department = ""
var catId = ""
var subDepartment = ""
var subId = ""
var subCatId = ""
var complainType = ""

class RegisterComplaintVC: UIViewController {
    
    @IBOutlet var lbDepartment: UILabel!
    @IBOutlet var lbSubDepartment: UILabel!
    @IBOutlet var lbComplainType: UILabel!
    @IBOutlet var tfName: UITextField!
    @IBOutlet var tfMobileNo: UITextField!
    @IBOutlet var tfWard: UITextField!
    @IBOutlet var tfStreet: UITextField!
    @IBOutlet var tfComplaintLocation: UITextView!
    @IBOutlet var tfDescription: UITextView!
    @IBOutlet var lblLat: UILabel!
    @IBOutlet var lblLong: UILabel!
    @IBOutlet weak var imgView: UIImageView!
    
    var wardViewModel = WardsViewModel()
    var streetViewModel = StreetViewModel()
    var registerViewModel = RegisterGrievancesViewModel()
    let locManager = CLLocationManager()
    let imagePicker = UIImagePickerController()

    override func viewDidLoad() {
        super.viewDidLoad()
        imagePicker.delegate = self

        self.lbDepartment.text = department
        self.lbSubDepartment.text = subDepartment
        self.lbComplainType.text = complainType
        self.tfMobileNo.text = CurrentUser.mobileNumber
        self.tfMobileNo.isUserInteractionEnabled = false

        let params = ["ulbid": "250",
                      "lang_id": CurrentUser.selectedLaungageID,
                      "access_key": "123456789qwerty"]
        self.wardViewModel.getWardList(with: params) { status in
            if status {
            }
        }
        locManager.requestWhenInUseAuthorization()

        if (locManager.authorizationStatus == .authorizedWhenInUse ||
            locManager.authorizationStatus == .authorizedAlways){
            guard let currentLocation = locManager.location else {
                return
            }
            print(currentLocation.coordinate.latitude)
            self.lblLat.text = "\(currentLocation.coordinate.latitude)"
            
            print(currentLocation.coordinate.longitude)
            self.lblLong.text = "\(currentLocation.coordinate.longitude)"

        }

    }
    
    @IBAction func clickback(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    @IBAction func btnCapturePhotoAction(_ sender: UIButton) {
        let actionSheet = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)
        
        let photoLibraryAction = UIAlertAction(title: "Photo Library", style: .default) { _ in
            self.openPhotoLibrary()
        }
        
        let cameraAction = UIAlertAction(title: "Camera", style: .default) { _ in
            self.openCamera()
        }
        
        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel, handler: nil)
        
        actionSheet.addAction(photoLibraryAction)
        actionSheet.addAction(cameraAction)
        actionSheet.addAction(cancelAction)
        
        present(actionSheet, animated: true, completion: nil)
    }
    func openPhotoLibrary() {
            imagePicker.sourceType = .photoLibrary
            present(imagePicker, animated: true, completion: nil)
        }
        
        func openCamera() {
            if UIImagePickerController.isSourceTypeAvailable(.camera) {
                imagePicker.sourceType = .camera
                present(imagePicker, animated: true, completion: nil)
            } else {
                // Camera not available on this device
                print("Camera not available")
                presentToastViewController(message: "Camera not available")
            }
        }
    @IBAction func btnCaptureLocationAction(_ sender: UIButton) {
        if (locManager.authorizationStatus == .authorizedWhenInUse ||
            locManager.authorizationStatus == .authorizedAlways){
            guard let currentLocation = locManager.location else {
                return
            }

            presentToastViewController(message: "Location captured")

            print(currentLocation.coordinate.latitude)
            self.lblLat.text = "\(currentLocation.coordinate.latitude)"
            
            print(currentLocation.coordinate.longitude)
            self.lblLong.text = "\(currentLocation.coordinate.longitude)"

        }
    }
    @IBAction func btnRegisterComplaintAction(_ sender: UIButton) {
        if self.tfName.text?.count == 0 {
            presentToastViewController(message: "Please enter name.")

        } else if self.tfMobileNo.text?.count == 0 {
            presentToastViewController(message: "Please enter mobile number.")

        } else if self.tfWard.text?.count == 0 {
            presentToastViewController(message: "Please select ward.")

        } else if self.tfStreet.text?.count == 0 {
            presentToastViewController(message: "Please select street.")

        } else if self.tfComplaintLocation.text?.count == 0 {
            presentToastViewController(message: "Please enter location.")

        } else if self.tfDescription.text?.count == 0 {
            presentToastViewController(message: "Please enter description.")

        } else {
            let params = ["ulbid": 250,
                          "person_name": self.tfName.text ?? "",
                          "hno": 0,
                          "address": self.tfComplaintLocation.text ?? "",
                          "ward_id": self.extractWardIDValue(from: self.wardViewModel.selectedWardData.wardID),
                          "street_id": self.extractStreetIDValue(from: self.streetViewModel.selectedStreetData.streetID),
                          "mobile": self.tfMobileNo.text ?? "",
                          "comp_desc": self.tfDescription.text ?? "",
                          "imei": CurrentUser.mobileNumber,
                          "lat" : self.lblLat.text ?? "",
                          "lng": self.lblLat.text ?? "",
                          "cat3_id": subCatId,
                          "access_key": "123456789qwerty",
                          "sub_cat_id": subId] as [String : Any]
            
            self.registerViewModel.getRegisterUser(with: params, image: self.imgView.image!) { status in
                if status {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.5, execute: {
                        presentToastViewController(message: "Complaint Registered successfully.")
                        for controller in self.navigationController!.viewControllers as Array {
                            if controller.isKind(of: MainVC.self) {
                                self.navigationController!.popToViewController(controller, animated: true)
                                break
                            }
                        }
                    })
                }
            }
        }

    }
    func extractWardIDValue(from wardID: WardID) -> Any {
        switch wardID {
        case .integer(let intValue):
            return intValue
        case .string(let stringValue):
            return stringValue
        }
    }
    func extractStreetIDValue(from wardID: StreetID) -> Any {
        switch wardID {
        case .integer(let intValue):
            return intValue
        case .string(let stringValue):
            return stringValue
        }
    }
    @IBAction func btnSelectWardAction(_ sender: UIButton) {
        guard let commonPopup = Storyboard.main.viewController(viewControllerClass: CommonPopUpVC.self) else {return}
        let attibutes = EKAttributes.InteractivePopupPreset(screenInteraction: .dismiss)
        view.endEditing(true)
        commonPopup.wardViewModel = self.wardViewModel
        commonPopup.delegate = self
        commonPopup.selectedPopupType = .ward
        SwiftEntryKit.display(entry: commonPopup, using:  attibutes)
    }
    @IBAction func btnSelectStreetAction(_ sender: UIButton) {
        guard let commonPopup = Storyboard.main.viewController(viewControllerClass: CommonPopUpVC.self) else {return}
        let attibutes = EKAttributes.InteractivePopupPreset(screenInteraction: .dismiss)
        view.endEditing(true)
        commonPopup.streetViewModel = self.streetViewModel
        commonPopup.delegate = self
        commonPopup.selectedPopupType = .street
        SwiftEntryKit.display(entry: commonPopup, using:  attibutes)
    }
}
extension RegisterComplaintVC: SelectDepartmentDelegate {
    func selectStreet(streetData: StreetData) {
        self.tfStreet.text = streetData.streetDesc
        self.streetViewModel.selectedStreetData = streetData

    }
    
    func selectDepartment(departmentList: DepartmentList) {
        
    }
    
    func selectZone(zoneData: ZoneData) {
        
    }
    
    func selectWard(wardData: WardData) {
        self.wardViewModel.selectedWardData = wardData
        self.tfWard.text = wardData.wardDesc
        
        var wardId: Any
        switch wardData.wardID {
        case .integer(let intValue):
            wardId = intValue
            
        case .string(let stringValue):
            wardId = stringValue

        }
      
        let params = ["ulbid": "250",
                      "lang_id": CurrentUser.selectedLaungageID,
                      "access_key": "123456789qwerty",
                      "ward_id": wardId] as [String : Any]
        self.streetViewModel.getStreetList(with: params) { status in
            if status {
            }
        }
    }
    
    
}
extension RegisterComplaintVC: UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            if let selectedImage = info[.originalImage] as? UIImage {
                // Handle the selected image
                self.imgView.image = selectedImage
            }
            picker.dismiss(animated: true, completion: nil)
        }
        
        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
            picker.dismiss(animated: true, completion: nil)
        }
}
