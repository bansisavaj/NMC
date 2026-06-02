//
//  ENewsPreviewVC.swift
//  NMC
//
//  Created by Kalpit Rathod on 03/07/23.
//

import UIKit

class ENewsPreviewVC: UIViewController {

    @IBOutlet var lblHeader: UILabel!
    @IBOutlet var tblView: UITableView!
    
    var eNewsViewModel = ENewsViewModel()
    var edition_no = String()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.tblView.register(cell: ENewsDetailCell.self)
        self.tblView.delegate = self
        self.tblView.dataSource = self
        
        let params = ["ulbid":"250",
                      "edition_no": self.edition_no,
                      "access_key": "123456789qwerty",
                      "lang_id": CurrentUser.selectedLaungageID]
        
        self.eNewsViewModel.getENewsDetails(with: params) { status in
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

extension ENewsPreviewVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "ENewsDetailCell") as? ENewsDetailCell else { return UITableViewCell() }
        let dict = self.eNewsViewModel.eNewsDetails
        cell.lblTitle.text = dict?.editionDesc
        cell.lblDate.text = dict?.editionDate
        cell.lblEditionDesc.text = dict?.editionDesc
        if let url = dict?.fileURL {
            cell.imgView.kf.setImage(with: URL(string: url))
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
}
