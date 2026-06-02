//
//  AdministrativeWingVC.swift
//  NMC
//
//  Created by Kalpit Rathod on 30/06/23.
//

import UIKit

class AdministrativeWingVC: UIViewController {
    
    @IBOutlet var tblView: UITableView!
    @IBOutlet var lblNavTitle: UILabel!

    let viewModel = AdministrativeWingViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.tblView.register(cell: AdministrativeWingTblCell.self)
        self.tblView.delegate = self
        self.tblView.dataSource = self
        
        let params = ["ulbid":"250",
                      "lang_id": CurrentUser.selectedLaungageID,
                      "u_type":"1,2",
                      "access_key": "123456789qwerty"]
        self.viewModel.getAdministrativeWingList(with: params) { status in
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

extension AdministrativeWingVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        self.viewModel.administrativeWing.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "AdministrativeWingTblCell") as? AdministrativeWingTblCell else { return UITableViewCell() }
        let dict = self.viewModel.administrativeWing[indexPath.row]
        cell.lbl.text = dict.title
        cell.img.kf.setImage(with: URL(string: dict.iconURL), placeholder: UIImage(named: "Administrative Wing"))
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        guard let vc = Storyboard.main.viewController(viewControllerClass: AdministrativeWingDetailVC.self) else {
            return
        }
        let dict = self.viewModel.administrativeWing[indexPath.row]
        vc.selectedUType = dict.id
        vc.navTitle = dict.title
        self.navigationController?.pushViewController(vc, animated: true)

    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
}
