//
//  OtherServiceVC.swift
//  NMC
//
//  Created by Kalpit Rathod on 03/07/23.
//

import UIKit
import WebKit

class OtherServiceVC: UIViewController {

    @IBOutlet var collectionView: UICollectionView!
    
    var arrOtherService = ["Aadhar Card Related Service",
                           "Pan Card Related Services",
                           "Voter ID",
                           "Passport Serivces",
                           "Maharashtra Govt",
                           "City Police",
                           "Collector Office",
                           "NIC",
                           "State Election Commission",
                           "Central election Commission"]
    var imgName = ["adhaar", "pan", "vote", "passport", "maharastragvt", "police", "office", "nic", "vote", "vote"]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.collectionView.register(cell: OtherServiceCell.self)
        self.collectionView.delegate = self
        self.collectionView.dataSource = self
    }
    
    @IBAction func clickback(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }

}

extension OtherServiceVC: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return self.arrOtherService.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "OtherServiceCell", for: indexPath) as? OtherServiceCell else { return UICollectionViewCell() }
        let dict = self.arrOtherService[indexPath.row]
        cell.lblTitle.text = dict
        cell.imgView.image = UIImage(named: self.imgName[indexPath.row])
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        switch indexPath.row {
        case 0:
            self.showLinksClicked(url: "https://uidai.gov.in/en/my-aadhaar/avail-aadhaar-services.html")
        case 1:
            self.showLinksClicked(url: "https://www.onlineservices.nsdl.com/paam/endUserRegisterContact.html")

        case 2:
            self.showLinksClicked(url: "https://www.nvsp.in/")

        case 3:
            self.showLinksClicked(url: "https://www.passportindia.gov.in/AppOnlineProject/welcomeLink")

        case 4:
            self.showLinksClicked(url: "https://www.maharashtra.gov.in/")

        case 5:
            self.showLinksClicked(url: "https://nagpurpolice.gov.in/en/")
            break
        case 6:
            self.showLinksClicked(url: "https://nagpur.gov.in/")

        case 7:
            self.showLinksClicked(url: "https://www.nic.in/")

        case 8:
            self.showLinksClicked(url: "https://mahasec.maharashtra.gov.in/")

        case 9:
            self.showLinksClicked(url: "https://eci.gov.in/")

        default:
            break
        }
    }
    func showLinksClicked(url: String) {
        guard let vc = Storyboard.main.viewController(viewControllerClass: WebViewVC.self) else {
            return
        }
        vc.url = url
        self.navigationController?.pushViewController(vc, animated: true)
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: collectionView.frame.size.width / 2, height: 90)
    }
}
