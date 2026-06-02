//
//  NMCGoVC.swift
//  NMC
//
//  Created by Kalpit Rathod on 03/07/23.
//

import UIKit
import SwiftEntryKit

class NMCGoVC: UIViewController {

    @IBOutlet var tfSelectZone: UITextField!
    @IBOutlet var stackAdress: UIStackView!
    @IBOutlet var viewDirection: UIViewX!
    @IBOutlet var lblAddress: UILabel!

    let viewModel = ZoneListViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let params = ["ulbid":"250",
                      "access_key": "123456789qwerty"]
        self.viewModel.getZoneList(with: params) { status in
            if status {
                
            }
        }
        self.viewDirection.alpha = 0.5
        self.viewDirection.isUserInteractionEnabled = false
    }
    override func viewDidDisappear(_ animated: Bool) {
        Utilities.hideProgress()
    }
    @IBAction func clickBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func clickToSelectZone(_ sender: Any) {
        guard let commonPopup = Storyboard.main.viewController(viewControllerClass: CommonPopUpVC.self) else {return}
        let attibutes = EKAttributes.InteractivePopupPreset(screenInteraction: .dismiss)
        view.endEditing(true)
        commonPopup.zoneViewModel = self.viewModel
        commonPopup.delegate = self
        commonPopup.selectedPopupType = .zone
        SwiftEntryKit.display(entry: commonPopup, using:  attibutes)
    }
    
    @IBAction func clickDirection(_ sender: UIButton) {
            UIApplication.shared.open(URL(string:
                                                self.viewModel.zoneDetails.wardLink)!)
        
    }
    
}
extension NMCGoVC: SelectDepartmentDelegate {
    func selectDepartment(departmentList: DepartmentList) {
        
    }
    func selectZone(zoneData: ZoneData) {
        self.tfSelectZone.text = zoneData.zoneName
        let params = ["ulbid":"250",
                      "access_key": "123456789qwerty",
                      "zone_id": zoneData.zoneID]

        self.viewModel.getZoneDetails(with: params) { status in
            if status {
                self.viewDirection.alpha = 1
                self.viewDirection.isUserInteractionEnabled = true

                self.lblAddress.text = self.viewModel.zoneDetails.wardAddress
            }
        }

    }
    func selectWard(wardData: WardData) {
        
    }
    func selectStreet(streetData: StreetData) {
        
    }
}
