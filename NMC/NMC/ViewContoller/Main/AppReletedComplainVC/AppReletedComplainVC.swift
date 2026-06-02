//
//  AppReletedComplainVC.swift
//  NMC
//
//  Created by bansi savaj on 11/07/23.
//

import UIKit

class AppReletedComplainVC: UIViewController {

    @IBOutlet var tfMessage: UITextView!
    
    var viewModel = ComplainViewModel()
    var typeID = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tfMessage.text = "Enter Complaints"
        tfMessage.textColor = UIColor.lightGray
        tfMessage.delegate = self
       
    }
    override func viewDidDisappear(_ animated: Bool) {
        Utilities.hideProgress()
    }
    @IBAction func btnBackAction(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    @IBAction func btnSubmitAction(_ sender: UIButton) {
        
        let params = ["ulbid": "250",
                      "lang_id": CurrentUser.selectedLaungageID,
                      "type_id": self.typeID,
                      "access_key": "123456789qwerty",
                      "user_id": "1",
                      "description": self.tfMessage.text ?? ""
        ] as [String : Any]
        self.viewModel.appRelatedComplain(with: params) { status in
            if status {
                self.navigationController?.popViewController(animated: true)
            }
        }
        
    }

}
extension AppReletedComplainVC: UITextViewDelegate {
    func textViewDidBeginEditing(_ textView: UITextView) {
        if textView.textColor == UIColor.lightGray {
            textView.text = nil
            textView.textColor = UIColor.black
        }
    }
    func textViewDidEndEditing(_ textView: UITextView) {
        if textView.text.isEmpty {
            textView.text = "Enter Complaints"
            textView.textColor = UIColor.lightGray
        }
    }
}
