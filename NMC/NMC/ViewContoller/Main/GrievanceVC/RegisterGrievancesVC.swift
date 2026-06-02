//
//  RegisterGrievancesVC.swift
//  NMC
//
//  Created by Kalpit Rathod on 04/07/23.
//

import UIKit

class RegisterGrievancesVC: UIViewController {

    @IBOutlet var tblView: UITableView!

    var viewModel = RegisterGrievancesViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.tblView.register(cell: RegisterGrievancesCell.self)
        self.tblView.delegate = self
        self.tblView.dataSource = self
        
        let params = ["ulbid": "250",
                      "lang_id": CurrentUser.selectedLaungageID,
                      "access_key": "123456789qwerty"]
        self.viewModel.getCategoryList(with: params) { status in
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

extension RegisterGrievancesVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        self.viewModel.grievancesCategory.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "RegisterGrievancesCell") as? RegisterGrievancesCell else { return UITableViewCell() }
//        cell.img.image = UIImage(named: self.arrData[indexPath.row].img)
        cell.lbl.text = self.viewModel.grievancesCategory[indexPath.row].description
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        guard let vc = Storyboard.main.viewController(viewControllerClass: RegisterGrievancesSubCatVC.self) else {
            return
        }
        let dict = self.viewModel.grievancesCategory[indexPath.row]
        vc.catId = dict.catID
        department = dict.description
        catId = dict.catID
        self.navigationController?.pushViewController(vc, animated: true)
    }
}
