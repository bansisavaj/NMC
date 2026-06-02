//
//  CheckStatusVC.swift
//  NMC
//
//  Created by bansi savaj on 13/07/23.
//

import UIKit

class CheckStatusVC: UIViewController {
    
    @IBOutlet var tblView: UITableView!
    
    var viewModel = CheckStatusViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.tblView.register(cell: CheckStatusCell.self)
        self.tblView.delegate = self
        self.tblView.dataSource = self
        
        let params = ["ulbid": "250",
                      "lang_id": CurrentUser.selectedLaungageID,
                      "imei": CurrentUser.mobileNumber,
                      "access_key": "123456789qwerty"]
        self.viewModel.appCheckStatus(with: params) { status in
            if status {
                DispatchQueue.main.async {
                    self.tblView.reloadData()
                }
            }
        }
    }
    override func viewDidDisappear(_ animated: Bool) {
        Utilities.hideProgress()
    }
    @IBAction func clickBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
}

extension CheckStatusVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        self.viewModel.checkStatus.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "CheckStatusCell") as? CheckStatusCell else { return UITableViewCell() }

        let dict = self.viewModel.checkStatus[indexPath.row]
        cell.lblAddress.text = dict.address
        cell.lblDate.text = dict.dateRegd.ChangeDateFormate(Currentformate: "dd-MM-yyyy HH:mm:ss", needDateFormate: "dd-MM-yyyy")
        cell.lblStatus.text = dict.grievanceStatusDesc
        cell.lblDescription.text = dict.compDesc
        cell.lblSubject.text = dict.subject
        cell.lblGrievanceId.text = dict.grievanceID
        cell.imgView.kf.setImage(with: URL(string: dict.fileURL), placeholder: UIImage(named: "Logo"))
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
//        guard let vc = Storyboard.main.viewController(viewControllerClass: RegisterGrievancesSubCatVC.self) else {
//            return
//        }
//        let dict = self.viewModel.grievancesCategory[indexPath.row]
//        vc.catId = dict.catID
//        department = dict.description
//        catId = dict.catID
//        self.navigationController?.pushViewController(vc, animated: true)
    }
}

