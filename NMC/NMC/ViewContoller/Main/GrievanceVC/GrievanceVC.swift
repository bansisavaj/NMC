//
//  GrievanceVC.swift
//  NMC
//
//  Created by Kalpit Rathod on 04/07/23.
//26.34

import UIKit

struct GrievanceStru {
    var img: String
    var str: String
}

class GrievanceVC: UIViewController {

    @IBOutlet var tblView: UITableView!
    var arrData: [GrievanceStru] = [GrievanceStru(img: "Register Grievances", str: "Register Grievances"), GrievanceStru(img: "Check Status", str: "Check Status")]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.tblView.register(cell: AdministrativeWingTblCell.self)
        self.tblView.delegate = self
        self.tblView.dataSource = self
    }
    
    @IBAction func clickBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
}

extension GrievanceVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        self.arrData.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "AdministrativeWingTblCell") as? AdministrativeWingTblCell else { return UITableViewCell() }
        cell.img.image = UIImage(named: self.arrData[indexPath.row].img)
        cell.lbl.text = self.arrData[indexPath.row].str
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if indexPath.row == 0 {
            guard let vc = Storyboard.main.viewController(viewControllerClass: RegisterGrievancesVC.self) else {
                return
            }
            self.navigationController?.pushViewController(vc, animated: true)
        } else {
            guard let vc = Storyboard.main.viewController(viewControllerClass: CheckStatusVC.self) else {
                return
            }
            self.navigationController?.pushViewController(vc, animated: true)

        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
}
