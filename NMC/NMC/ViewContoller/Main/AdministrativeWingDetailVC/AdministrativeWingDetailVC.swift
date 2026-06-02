//
//  AdministrativeWingDetailVC.swift
//  NMC
//
//  Created by Kalpit Rathod on 30/06/23.
//

import UIKit

class AdministrativeWingDetailVC: UIViewController {

    @IBOutlet var tblView: UITableView!
    @IBOutlet var lblNavTitle: UILabel!

    let viewModel = AdministrativeWingViewModel()
    var selectedUType = "4"
    var navTitle = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.tblView.register(cell: AdministrativeWingDetailTblCell.self)
        self.tblView.delegate = self
        self.tblView.dataSource = self
        
        let params = ["ulbid":"250",
                      "lang_id":CurrentUser.selectedLaungageID,
                      "u_type":self.selectedUType,
                      "access_key":"123456789qwerty"]
        self.viewModel.getAdministrativeWingDetails(with: params) { status in
            if status {
                DispatchQueue.main.async {
                    self.tblView.reloadData()
                }
            }
        }
        
        if self.selectedUType == "4" {
            self.lblNavTitle.text = "Zonal Officers"
            
        } else {
            self.lblNavTitle.text = self.navTitle
        }
        
    }
    override func viewDidDisappear(_ animated: Bool) {
        Utilities.hideProgress()
    }
    @IBAction func clickBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
}

extension AdministrativeWingDetailVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        self.viewModel.administrativeWingDetails.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "AdministrativeWingDetailTblCell") as? AdministrativeWingDetailTblCell else { return UITableViewCell() }
        let dict = self.viewModel.administrativeWingDetails[indexPath.row]
        cell.lblName.text = dict.name
        cell.lblTelephone.text = dict.telephone
        cell.lblEmail.text = dict.email
        cell.lblDesignation.text = dict.designation
        cell.lblMobileNo.text = dict.mobile
        cell.imgView.kf.setImage(with: URL(string: dict.fileURL), placeholder: UIImage(named: "Logo"))
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
}
