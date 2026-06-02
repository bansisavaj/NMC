//
//  Helper.swift
//  OurCity
//
//  Created by Kalpit Rathod on 15/12/22.
//

import Foundation
import UIKit
import AVFoundation

enum Storyboard: String {
    case main
    
    func storyBoardName() -> String {
        switch self {
        case .main: return "Main"
        }
    }
    
    var instance: UIStoryboard {
        return UIStoryboard(name: self.name, bundle: Bundle.main)
    }
    
    var initialViewController: UIViewController? {
        return instance.instantiateInitialViewController()
    }
    
    private var name: String {
        return self.storyBoardName() //rawValue.prefix(1).uppercased() + rawValue.dropFirst()
    }
    
    func viewController<T: UIViewController>(viewControllerClass: T.Type) -> T? {
        let storyboardID = (viewControllerClass as UIViewController.Type).storyboardID
        return instance.instantiateViewController(withIdentifier: storyboardID) as? T
    }
}

extension UIViewController {
    static var storyboardID: String {
        return "\(self)"
    }
    
    func getThumbnailImageFromVideoUrl(url: URL, completion: @escaping ((_ image: UIImage?)->Void)) {
        DispatchQueue.global().async { //1
            let asset = AVAsset(url: url) //2
            let avAssetImageGenerator = AVAssetImageGenerator(asset: asset) //3
            avAssetImageGenerator.appliesPreferredTrackTransform = true //4
            let thumnailTime = CMTimeMake(value: 2, timescale: 1) //5
            do {
                let cgThumbImage = try avAssetImageGenerator.copyCGImage(at: thumnailTime, actualTime: nil) //6
                let thumbNailImage = UIImage(cgImage: cgThumbImage) //7
                DispatchQueue.main.async { //8
                    completion(thumbNailImage) //9
                }
            } catch {
                print(error.localizedDescription) //10
                DispatchQueue.main.async {
                    completion(nil) //11
                }
            }
        }
    }

}
//extension String {
//    var isValidContact: Bool {
//        let phoneNumberRegex = "^[6-9]\\d{9}$"
//        let phoneTest = NSPredicate(format: "SELF MATCHES %@", phoneNumberRegex)
//        let isValidPhone = phoneTest.evaluate(with: self)
//        return isValidPhone
//    }
//} 

//extension UIViewController{
//    func setDropDown(dropDown:DropDown, view:UIView, selectionCloser :@escaping SelectionClosure, arrData : [String]) {
//        dropDown.anchorView = view
//        dropDown.direction = .any
//        dropDown.topOffset = CGPoint(x: 0, y:-(dropDown.anchorView?.plainView.bounds.height)!)
//        dropDown.bottomOffset = CGPoint(x: 0, y:(dropDown.anchorView?.plainView.bounds.height)!)
//        //        dropDown.dropShadow(color: .whi, offSet: CGSize(width: 1, height: 2))
//        //        dropDown.setBorder(width: 1, color: .white)
//        dropDown.width = view.frame.size.width
//        dropDown.cellHeight = 35
//        dropDown.backgroundColor = .white
//        dropDown.selectionBackgroundColor = .white
//        dropDown.textFont = UIFont(name: "Avenir Next Medium", size: 14)!
//        dropDown.textColor = .darkGray
//        //        dropDown.selectedTextColor = UIColor(named: textFieldColors.DarkBlueThameColor.rawValue) ?? .systemBlue
//        dropDown.dataSource = arrData
//        dropDown.cornerRadius = 8
//        dropDown.selectionAction = selectionCloser
//        dropDown.show()
//    }
//}
