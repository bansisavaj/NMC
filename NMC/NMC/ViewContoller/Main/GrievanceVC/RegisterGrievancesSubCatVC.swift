//
//  RegisterGrievancesSubCatVC.swift
//  NMC
//
//  Created by bansi savaj on 12/07/23.
//

import UIKit

class RegisterGrievancesSubCatVC: UIViewController {
    
    @IBOutlet var tblView: UITableView!

    var viewModel = RegisterGrievancesViewModel()
    var catId: String = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.tblView.register(cell: RegisterGrievancesCell.self)
        self.tblView.delegate = self
        self.tblView.dataSource = self
        
        let params = ["ulbid": "250",
                      "lang_id": CurrentUser.selectedLaungageID,
                      "cat_id": self.catId,
                      "access_key": "123456789qwerty"]
        self.viewModel.getSubCategoryList(with: params) { status in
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

extension RegisterGrievancesSubCatVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        self.viewModel.grievancesSubCategory.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "RegisterGrievancesCell") as? RegisterGrievancesCell else { return UITableViewCell() }
//        cell.img.image = UIImage(named: self.arrData[indexPath.row].img)
        cell.lbl.text = self.viewModel.grievancesSubCategory[indexPath.row].subDesc
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
 
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {

        guard let vc = Storyboard.main.viewController(viewControllerClass: ComplainTypeVC.self) else {
            return
        }
        let dict = self.viewModel.grievancesSubCategory[indexPath.row]
        subDepartment = dict.subDesc ?? ""
        subId = dict.subCatID ?? ""
        self.navigationController?.pushViewController(vc, animated: true)

    }
}
