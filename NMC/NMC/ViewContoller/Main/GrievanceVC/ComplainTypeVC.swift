//
//  ComplainTypeVC.swift
//  NMC
//
//  Created by bansi savaj on 22/02/24.
//

import UIKit

class ComplainTypeVC: UIViewController {

    @IBOutlet var tblView: UITableView!

    var viewModel = RegisterGrievancesViewModel()
//    var subCatId: String = ""

    override func viewDidLoad() {
        super.viewDidLoad()
        self.tblView.register(cell: RegisterGrievancesCell.self)
        self.tblView.delegate = self
        self.tblView.dataSource = self

        let params = ["ulbid": "250",
                      "lang_id": CurrentUser.selectedLaungageID,
                      "sub_cat_id": subId,
                      "access_key": "123456789qwerty"]
        self.viewModel.getComplainTypeList(with: params) { status in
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
extension ComplainTypeVC: UITableViewDelegate, UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        self.viewModel.grievancesComplainType.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "RegisterGrievancesCell") as? RegisterGrievancesCell else { return UITableViewCell() }
        //        cell.img.image = UIImage(named: self.arrData[indexPath.row].img)
        cell.lbl.text = self.viewModel.grievancesComplainType[indexPath.row].csDesc
        return cell
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        guard let vc = Storyboard.main.viewController(viewControllerClass: RegisterComplaintVC.self) else {
            return
        }
        let dict = self.viewModel.grievancesComplainType[indexPath.row]
        subCatId = dict.csID
        complainType = dict.csDesc
        self.navigationController?.pushViewController(vc, animated: true)

    }
}
