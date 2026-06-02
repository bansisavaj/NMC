//
//  NotificationVC.swift
//  NMC
//
//  Created by Kalpit Rathod on 03/07/23.
//

import UIKit

class NotificationVC: UIViewController {

    @IBOutlet var tblView: UITableView!
    
    let notificationViewModel = NotificationViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.tblView.register(cell: NotificationCell.self)
        self.tblView.delegate = self
        self.tblView.dataSource = self
        
        let params = ["ulbid":"250",
                      "lang_id":CurrentUser.selectedLaungageID,
                      "access_key": "123456789qwerty"]
        self.notificationViewModel.getNotificationList(with: params) { status in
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
    @IBAction func clickback(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }

}

extension NotificationVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        self.notificationViewModel.notificationData.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "NotificationCell") as? NotificationCell else { return UITableViewCell() }
        let dict = self.notificationViewModel.notificationData[indexPath.row]
        cell.lblTitle.text = dict.title
        cell.lblMsg.text = dict.message
        cell.lblDateTime.text = dict.date + " " + dict.time
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
//        guard let vc = Storyboard.main.viewController(viewControllerClass: ENewsPreviewVC.self) else {
//            return
//        }
//        self.navigationController?.pushViewController(vc, animated: true)
    }
    
}
