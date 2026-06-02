//
//  SidemanuVC.swift
//  NMC
//
//  Created by Kalpit Rathod on 03/07/23.
//

import UIKit

class SidemanuVC: UIViewController {

    @IBOutlet var tblView: UITableView!
    var arrDataa: [MainStruct] = [home, aboutUS,NMCWings,PayYourDues,ENews,CitizenCentricOnline,RTI,SmartIdeaBox,OtherServices,User, profile, ContectUS, logout]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.tblView.register(cell: SIdemanuCell.self)
        self.tblView.delegate = self
        self.tblView.dataSource = self

    }

    @IBAction func btnCancelAction(_ sender: UIButton) {
        self.dismiss(animated: true)

    }


}

extension SidemanuVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.arrDataa.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "SIdemanuCell") as? SIdemanuCell else { return UITableViewCell() }
        let dict = self.arrDataa[indexPath.row]
        cell.img.image = UIImage(named: dict.img)
        cell.lbl.text = dict.str
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        switch indexPath.row {
        case 0:
            self.dismiss(animated: true)
            
        case 1:
            guard let vc = Storyboard.main.viewController(viewControllerClass: AboutusVC.self) else {
                return
            }
            self.navigationController?.pushViewController(vc, animated: true)

        case 2:
            guard let vc = Storyboard.main.viewController(viewControllerClass: AdministrativeWingVC.self) else {
                return
            }
            self.navigationController?.pushViewController(vc, animated: true)

        case 3:
            guard let vc = Storyboard.main.viewController(viewControllerClass: PayyourDuesVC.self) else {
                return
            }
            self.navigationController?.pushViewController(vc, animated: true)

        case 4:
            guard let vc = Storyboard.main.viewController(viewControllerClass: ENewsVC.self) else {
                return
            }
            self.navigationController?.pushViewController(vc, animated: true)

        case 5:
            self.showLinksClicked(url: "https://nmcnagpur.gov.in/rtsinformation")

        case 6:
            self.showLinksClicked(url: "https://rtionline.maharashtra.gov.in")

        case 7:
            guard let vc = Storyboard.main.viewController(viewControllerClass: SmartIdeaBoxVC.self) else {
                return
            }
            self.navigationController?.pushViewController(vc, animated: true)
        case 8:
            guard let vc = Storyboard.main.viewController(viewControllerClass: OtherServiceVC.self) else {
                return
            }
            self.navigationController?.pushViewController(vc, animated: true)
        case 11:
            guard let vc = Storyboard.main.viewController(viewControllerClass: ContectUSVC.self) else {
                return
            }
            self.navigationController?.pushViewController(vc, animated: true)
        case 9:
            guard let vc = Storyboard.main.viewController(viewControllerClass: NMCGoVC.self) else {
                return
            }
            self.navigationController?.pushViewController(vc, animated: true)
        case 10:
            guard let vc = Storyboard.main.viewController(viewControllerClass: ProfileDetailsVC.self) else {
                return
            }
            self.navigationController?.pushViewController(vc, animated: true)
            break
        case 12:

                let alertController = UIAlertController(title: "Logout Confirmation", message: "Are you sure you want to logout?", preferredStyle: .alert)

                let yesAction = UIAlertAction(title: "Yes", style: .default) { (_) in
                    // Handle logout action here
                    CurrentUser.cleanup()

                    guard let rootVC = UIStoryboard.init(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "LoginVC") as? LoginVC else {
                        return
                    }
                    let navigationController = UINavigationController(rootViewController: rootVC)
                    navigationController.navigationBar.isHidden = true

                    UIApplication.shared.windows.first?.rootViewController = navigationController
                    UIApplication.shared.windows.first?.makeKeyAndVisible()

                }

                let noAction = UIAlertAction(title: "No", style: .cancel) { (_) in
                    // Do nothing or handle cancellation
                }

                alertController.addAction(yesAction)
                alertController.addAction(noAction)

                present(alertController, animated: true, completion: nil)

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
}

