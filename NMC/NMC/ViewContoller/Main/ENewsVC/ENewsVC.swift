//
//  ENewsVC.swift
//  NMC
//
//  Created by Kalpit Rathod on 03/07/23.
//

import UIKit

class ENewsVC: UIViewController {

    @IBOutlet var lblHeader: UILabel!
    @IBOutlet var tblView: UITableView!
    
    var eNewsViewModel = ENewsViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.tblView.register(cell: ENewsCell.self)
        self.tblView.delegate = self
        self.tblView.dataSource = self
        
        let params = ["ulbid":"250",
                      "lang_id": CurrentUser.selectedLaungageID,
                      "access_key": "123456789qwerty"]
        self.eNewsViewModel.getENewsList(with: params) { status in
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

extension ENewsVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        self.eNewsViewModel.eNewsData.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "ENewsCell") as? ENewsCell else { return UITableViewCell() }
        let dict = self.eNewsViewModel.eNewsData[indexPath.row]
        cell.lblEdition.text = dict.editionDesc
        cell.lblDate.text = dict.editionDate
        cell.imgView.kf.setImage(with: URL(string: dict.fileURL), placeholder: UIImage(named: "Logo"))
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        guard let vc = Storyboard.main.viewController(viewControllerClass: ENewsPreviewVC.self) else {
            return
        }
        let dict = self.eNewsViewModel.eNewsData[indexPath.row]
        vc.edition_no = dict.contentNo
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
}
