//
//  MainVC.swift
//  NMC
//
//  Created by Kalpit Rathod on 29/06/23.
//

import UIKit
import SideMenu

struct MainStruct {
    var Color: String
    var colorBorder: String
    var img: String
    var str: String
}

let home = MainStruct(Color: "E0DCFF", colorBorder: "EA9EA6",img: "home", str: "Home")
let aboutUS = MainStruct(Color: "FFD1D6", colorBorder: "EA9EA6",img: "About Us", str: "About Us")
let NMCWings = MainStruct(Color: "C5FAD9", colorBorder: "8FD1A8",img: "NMC Wings", str: "NMC Wings")
let PayYourDues = MainStruct(Color: "FFFDE1", colorBorder: "D6D18F",img: "Pay Your Dues", str: "Pay Your Dues")
let ENews = MainStruct(Color: "FAE3FB", colorBorder: "DCB3DE",img: "E News", str: "E News letter")
let CitizenCentricOnline = MainStruct(Color: "DEFCFC", colorBorder: "6BDADA",img: "Citizen Centric Online", str: "Citizen Centric Online Services (RTS)")
let RTI = MainStruct(Color: "F8F1F1", colorBorder: "E4BBBB",img: "RTI", str: "RTI")
let SmartIdeaBox = MainStruct(Color: "E0DCFF", colorBorder: "A79EE7",img: "Smart Idea Box", str: "Smart Idea Box For Citizens")
let OtherServices = MainStruct(Color: "ECEFEF", colorBorder: "D2D2D2",img: "Other Services", str: "Other Services")
let ContectUS = MainStruct(Color: "DEFCE3", colorBorder: "A6DEAF",img: "Call", str: "Contact Us")
let User = MainStruct(Color: "b7e2ff", colorBorder: "F1C0DA",img: "geo_ios", str: "Geo NMC")
let profile = MainStruct(Color: "79155B", colorBorder: "79155B",img: "User", str: "Profile")
let logout = MainStruct(Color: "F8CDE4", colorBorder: "F1C0DA",img: "LogOut", str: "Logout")

let Grievance = MainStruct(Color: "FFD1D6", colorBorder: "EA9EA6",img: "Grievance", str: "Grievance")
let OtherComplaints = MainStruct(Color: "C5FAD9", colorBorder: "8FD1A8",img: "Other Complaints", str: "Other Complaints")

class MainVC: UIViewController {

    @IBOutlet var collectionView: UICollectionView!
    @IBOutlet var sgmt: UISegmentedControl!
    @IBOutlet var collectionVIewTop: NSLayoutConstraint!


    var arrData: [MainStruct] = []
    let viewModel = MainViewModel()

    let animationDuration: Double = 0.5
    let delayBase: Double = 0.3
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        sgmt.layer.borderColor = UIColor.white.cgColor
        sgmt.layer.borderWidth = 1
        sgmt.setTitleTextAttributes([NSAttributedString.Key.foregroundColor: UIColor.white], for: .normal)
        sgmt.setTitleTextAttributes([NSAttributedString.Key.foregroundColor: UIColor(hex: "4AA5C4")], for: .selected)
        
        self.collectionView.register(cell: MainCell.self)
        self.collectionView.delegate = self
        self.collectionView.dataSource = self
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        SideMenuManager.default.menuLeftNavigationController = storyboard.instantiateViewController(withIdentifier:"LeftMenuNavigationController") as? UISideMenuNavigationController
//        self.collectionView.performBatchUpdates {
//            self.collectionView.reloadData()
//        }
        
//        self.collectionVIewTop.constant = 0

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5, execute: {
            self.arrData.removeAll()
            self.arrData.append(contentsOf: [aboutUS,NMCWings,PayYourDues,ENews,CitizenCentricOnline,RTI,SmartIdeaBox,OtherServices,ContectUS,User])

    //        self.collectionView.performBatchUpdates {
    //            self.collectionView.reloadSections(IndexSet(integer: 0))
    //        }
            self.collectionView.reloadData()
            
            self.collectionVIewTop.constant = 0
            UIView.animate(withDuration: 0.5) {
                self.view.layoutIfNeeded()
            }
        })
//        let params = ["ulbid": "250",
//                      "imei": "9269914102"]

//        self.viewModel.getFeedbackPendingGrievances(with: params) { isSucceed in
//            if isSucceed {
//                self.viewModel.currentFeedback = self.viewModel.feedbackPendingGrievances.first
//                self.viewModel.currentIndex = 0
//                StartRatingView.sharedInstance.showPopup(viewModel: self.viewModel, parentview: self.view, vc: self, delegate: self, frame: self.view.frame)
//            }
//        }
        self.getFeedbackPendingGrievances()
        
    }
    override func viewDidDisappear(_ animated: Bool) {
        Utilities.hideProgress()
    }
    func getFeedbackPendingGrievances() {
        let params = ["ulbid": "250",
                      "imei": CurrentUser.mobileNumber]
        self.viewModel.getFeedbackPendingGrievances(with: params) { isSucceed in
            if isSucceed {
                self.viewModel.currentFeedback = self.viewModel.feedbackPendingGrievances.first
                StartRatingView.sharedInstance.showPopup(viewModel: self.viewModel, parentview: self.view, vc: self, delegate: self, frame: self.view.frame)
            }
        }
    }
    
    func getFeedback() {
        if let data = CurrentUser.loginData {
            if data.otpStatus == 2 {
                
            }
        }
    }
//    override func viewDidAppear(_ animated: Bool) {
//
//
//    }

    @IBAction func clickNotificaiton(_ sender: UIButton) {
        guard let vc = Storyboard.main.viewController(viewControllerClass: NotificationVC.self) else {
            return
        }
        self.navigationController?.pushViewController(vc, animated: true)

    }
    
    @IBAction func clickSidemanu(_ sender: UIButton) {
        present(SideMenuManager.default.menuLeftNavigationController!, animated: true, completion: nil)
    }

    
    @IBAction func sgmtChange(_ sender: UISegmentedControl) {
        arrData.removeAll()
        if sender.selectedSegmentIndex == 0 {
            arrData.append(contentsOf: [aboutUS,NMCWings,PayYourDues,ENews,CitizenCentricOnline,RTI,SmartIdeaBox,OtherServices,ContectUS,User])
        } else {
            arrData.append(contentsOf: [Grievance,OtherComplaints])
        }
//        self.collectionView.performBatchUpdates {
            self.collectionView.reloadData()
//        }
    }
}

extension MainVC: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return arrData.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "MainCell", for: indexPath) as? MainCell else { return UICollectionViewCell() }
        let dict = self.arrData[indexPath.row]
        cell.img.image = UIImage(named: dict.img)
        cell.view.backgroundColor = UIColor(hex: dict.Color)
        cell.view.layer.borderColor = UIColor(hex: dict.colorBorder).cgColor
        cell.view.layer.borderWidth = 1
        cell.lbl.text = dict.str
        cell.bgView.alpha = 0 // make cell initial state transparent

        return cell
    }
    func collectionView(_ collectionView: UICollectionView, willDisplay cell: UICollectionViewCell, forItemAt indexPath: IndexPath) {
        if let cell = cell as? MainCell {
            //        let viewsPerRow = 2
            //        let column = Double(indexPath.row % viewsPerRow)
            //        let row = floor(Double(indexPath.row / viewsPerRow))
            //        let distance = sqrt(pow(column, 2) + pow(row, 2))
            //        let delay = sqrt(distance) * delayBase
//            UIView.animate(withDuration: animationDuration, delay: 0, options: [], animations: {
//                cell.bgView.alpha = 1
//
//            })
            let delay = sqrt(Double(indexPath.row)) * delayBase
            UIView.animate(withDuration: animationDuration, delay: delay, options: .curveEaseOut, animations: {
                cell.bgView.alpha = 1
            })
//            UIView.performWithoutAnimation {
//                self.collectionView.reloadItems(at: [indexPath])
//            }
        }

        
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if self.sgmt.selectedSegmentIndex == 0{
            if indexPath.row == 0 {
                guard let vc = Storyboard.main.viewController(viewControllerClass: AboutusVC.self) else {
                    return
                }
                self.navigationController?.pushViewController(vc, animated: true)
            } else if indexPath.row == 1 {
                guard let vc = Storyboard.main.viewController(viewControllerClass: AdministrativeWingVC.self) else {
                    return
                }
                self.navigationController?.pushViewController(vc, animated: true)
            } else if indexPath.row == 2 {
                guard let vc = Storyboard.main.viewController(viewControllerClass: PayyourDuesVC.self) else {
                    return
                }
                self.navigationController?.pushViewController(vc, animated: true)
            } else if indexPath.row == 3 {
                guard let vc = Storyboard.main.viewController(viewControllerClass: ENewsVC.self) else {
                    return
                }
                self.navigationController?.pushViewController(vc, animated: true)
                
            } else if indexPath.row == 4 {
                self.showLinksClicked(url: "https://nmcnagpur.gov.in/rtsinformation")
                
            } else if indexPath.row == 5 {
                self.showLinksClicked(url: "https://rtionline.maharashtra.gov.in")
                
            } else if indexPath.row == 6 {
                guard let vc = Storyboard.main.viewController(viewControllerClass: SmartIdeaBoxVC.self) else {
                    return
                }
                self.navigationController?.pushViewController(vc, animated: true)
            } else if indexPath.row == 7 {
                guard let vc = Storyboard.main.viewController(viewControllerClass: OtherServiceVC.self) else {
                    return
                }
                self.navigationController?.pushViewController(vc, animated: true)
            } else if indexPath.row == 8 {
                guard let vc = Storyboard.main.viewController(viewControllerClass: ContectUSVC.self) else {
                    return
                }
                self.navigationController?.pushViewController(vc, animated: true)
            } else if indexPath.row == 9 {
                guard let vc = Storyboard.main.viewController(viewControllerClass: NMCGoVC.self) else {
                    return
                }
                self.navigationController?.pushViewController(vc, animated: true)
            }
        } else {
            if indexPath.row == 0 {
                guard let vc = Storyboard.main.viewController(viewControllerClass: GrievanceVC.self) else {
                    return
                }
                self.navigationController?.pushViewController(vc, animated: true)
            } else {
                
                guard let vc = Storyboard.main.viewController(viewControllerClass: OtherComplainsVC.self) else {
                    return
                }
                self.navigationController?.pushViewController(vc, animated: true)

            }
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
        return CGSize(width: collectionView.frame.size.width / 2, height: 180)
    }
}
extension MainVC: StartRatingViewDelegate {
    
    func dismissPopup() {
        
    }
    
}
