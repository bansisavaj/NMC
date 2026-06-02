//
//  OccupancyCertificateVC.swift
//  NMC
//
//  Created by Kalpit Rathod on 04/07/23.
//

import UIKit

class OccupancyCertificateVC: UIViewController {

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

extension OccupancyCertificateVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        self.arrData.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "AdministrativeWingTblCell") as? AdministrativeWingTblCell else { return UITableViewCell() }
        cell.img.image = UIImage(named: self.arrData[indexPath.row].img)
        cell.lbl.text = self.arrData[indexPath.row].str
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
}
