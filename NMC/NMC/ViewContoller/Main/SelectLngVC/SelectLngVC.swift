//
//  SelectLngVC.swift
//  NMC
//
//  Created by Kalpit Rathod on 29/06/23.
//

import UIKit

class SelectLngVC: UIViewController {

    @IBOutlet weak var viewBG: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        DispatchQueue.main.async {
            self.viewBG.roundCorners(corners: [.bottomLeft, .bottomRight], radius: 10)
        }
    }
    

    @IBAction func clicnMarathi(_ sender: UIButton) {
        guard let vc = Storyboard.main.viewController(viewControllerClass: MainVC.self) else {
            return
        }
        CurrentUser.setselectedLaungageID("1")
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func clicnENG(_ sender: UIButton) {
        guard let vc = Storyboard.main.viewController(viewControllerClass: MainVC.self) else {
            return
        }
        CurrentUser.setselectedLaungageID("1")
        self.navigationController?.pushViewController(vc, animated: true)
    }
}
