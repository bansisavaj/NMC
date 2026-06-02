//
//  ViewController.swift
//  NMC
//
//  Created by Kalpit Rathod on 26/06/23.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet var img: UIImageView!
    override func viewDidLoad() {
        super.viewDidLoad()
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
            if CurrentUser.isLoggedIn {
                if CurrentUser.selectedLaungageID == "0" {
                    guard let vc = Storyboard.main.viewController(viewControllerClass: MainVC.self) else {
                        return
                    }
                    self.navigationController?.pushViewController(vc, animated: true)

                } else {
                    guard let vc = Storyboard.main.viewController(viewControllerClass: MainVC.self) else {
                        return
                    }
                    self.navigationController?.pushViewController(vc, animated: true)
                }
            } else {
                guard let vc = Storyboard.main.viewController(viewControllerClass: LoginVC.self) else {
                    return
                }
                self.navigationController?.pushViewController(vc, animated: true)

            }
        }
    }
}

