//
//  Utilities.swift
//  UpRize
//
//  Created by Vishal_Malvi on 18/02/21.
//  Copyright © 2021 Vtech Inc. All rights reserved.
//

import UIKit
import IHProgressHUD
import SwiftyJSON
import Alamofire
import DropDown

enum DocType {
    case resume
    case w9Form
    case agreement
    case invoice
}

struct Utilities {
    
    static func showProgress(strMessage: String? = nil) {
        if strMessage == nil {
            IHProgressHUD.set(defaultMaskType: .black)
            IHProgressHUD.show()
        } else {
            IHProgressHUD.show(withStatus: strMessage)
        }
        
        //HUD.show(.progress)
    }
    
    static func hideProgress() {
        DispatchQueue.main.async {
            IHProgressHUD.dismiss()
          //  HUD.hide()
        }
    }
    
    static func autoLogOut() {
        CurrentUser.cleanup()
//        let storyboard = UIStoryboard(name: "Main", bundle: nil)
//        let loginvc = storyboard.instantiateViewController(withIdentifier: "LoginVC") as! LoginVC
//        let navigationController = UINavigationController(rootViewController: loginvc)
//        navigationController.isNavigationBarHidden = true
//        UIApplication.shared.windows.first?.rootViewController = navigationController
    }
    
    
    static func updateRootViewController()  {
//        if CurrentUser.isLoggedIn {
//            guard let TabBarvc = Storyboard.Tabbar.viewController(viewControllerClass: TabbarVC.self) else {
//                return
//            }
//            let navigationController = UINavigationController(rootViewController: TabBarvc)
//            navigationController.isNavigationBarHidden = true
//            UIApplication.shared.windows.first?.rootViewController = navigationController
//        } else {
//            guard let LoginVC = Storyboard.main.viewController(viewControllerClass: LoginVC.self) else {return}
//
//            let navigationController = UINavigationController(rootViewController: LoginVC)
//            navigationController.isNavigationBarHidden = true
//            UIApplication.shared.windows.first?.rootViewController = navigationController
//        }
    }
    
//    static func updateCandidateProfileData(jsonData: JSON)  {
//
//        do {
//            try  CurrentUser.setCandidateProfileData(jsonData.rawData())
//            guard let data = CurrentUser.candidateProfileData  else {return}
//            let json = JSON(data)
//            CandidateProfileDetailsSession.model.updateValues(withJSON: json)
//        } catch  {
//            print("error")
//        }
//    }
//
//    static func updateClientProfileData(jsonData: JSON)  {
//        do {
//            try  CurrentUser.setClientProfileData(jsonData.rawData())
//            guard let data = CurrentUser.clientProfileData  else {return}
//            let json = JSON(data)
//            ClientProfileDetailsSession.model.updateValues(withJSON: json)
//        } catch  {
//            print("error")
//        }
//    }
    
//    static func profileUploadFile(with imageData : Data , name : String , fileName : String ,mimeType : String, params: [String: Any]? = nil, completionHandler:@escaping ((Any? , Error?) -> Void)) {
//        
//        let header: HTTPHeaders = ["user_token": CurrentUser.userToken]
//        let url = try! URLRequest(url: constantWebUrl.shared.commonUploadDataUrl, method: .post, headers: header)
//        Alamofire.upload(multipartFormData: { multipartFormData in
//            multipartFormData.append(imageData, withName: name, fileName: fileName, mimeType: mimeType)
//            
//        }, with: url) { result in
//            switch result {
//            case let .success(upload, _, _):
//                upload.responseJSON { response in
//                    
//                    return completionHandler(response.result.value, nil)
//                }
//                
//            case let .failure(error):
//               
//                return completionHandler(nil, error)
//            }
//        }
//    }
    
    static func saveFileInDevice(url : URL , controller : UIViewController, docType: DocType)  {
        
        let fileName = String((url.lastPathComponent)) as NSString
        // Create destination URL
        let documentsUrl:URL =  FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        let destinationFileUrl = documentsUrl.appendingPathComponent("\(fileName)")
        //Create URL to the source file you want to download
        let sessionConfig = URLSessionConfiguration.default
        let session = URLSession(configuration: sessionConfig)
        let request = URLRequest(url:url)
        showProgress()
        let task = session.downloadTask(with: request) { (tempLocalUrl, response, error) in
            if let tempLocalUrl = tempLocalUrl, error == nil {
                // Success
                DispatchQueue.main.async {
                    hideProgress()
                }
                
                if let statusCode = (response as? HTTPURLResponse)?.statusCode {
                    print("Successfully downloaded. Status code: \(statusCode)")
                }
                do {
                    try FileManager.default.copyItem(at: tempLocalUrl, to: destinationFileUrl)
                    do {
                        //Show UIActivityViewController to save the downloaded file
                        let contents  = try FileManager.default.contentsOfDirectory(at: documentsUrl, includingPropertiesForKeys: nil, options: .skipsHiddenFiles)
                        for indexx in 0..<contents.count {
                            if contents[indexx].lastPathComponent == destinationFileUrl.lastPathComponent {
                                let activityViewController = UIActivityViewController(activityItems: [contents[indexx]], applicationActivities: nil)
                                DispatchQueue.main.async {
                                    controller.present(activityViewController, animated: true, completion: nil)
                                }
                            }
                        }
                    }
                    catch (let err) {
                        print("error: \(err)")
                        DispatchQueue.main.async {
                            presentToastViewController(message: err.localizedDescription)
                            hideProgress()
                        }
                    }
                } catch (let writeError) {
                    DispatchQueue.main.async {
                        switch docType {
                        case .agreement:
                            presentToastViewController(message: "Agreement is already present....!")
                        case .invoice:
                            presentToastViewController(message: "Invoice is already present....!")
                        case .resume:
                            presentToastViewController(message: "Resume is already present....!")
                        case .w9Form:
                            presentToastViewController(message: "W9Form is already present....!")
                        }
                        hideProgress()
                    }
                    print("Error creating a file \(destinationFileUrl) : \(writeError)")
                }
            } else {
                DispatchQueue.main.async {
                    presentToastViewController(message: error?.localizedDescription ?? "")
                    hideProgress()
                }
                print("Error took place while downloading a file. Error description: \(error?.localizedDescription ?? "")")
            }
        }
        task.resume()
    }
    
   static func printResponse(url : String, response : DataResponse<Any>) {
        print("ResponseURL:\(url)")

        if let jsonHeaders = response.response?.allHeaderFields {
            do {
                let data = try JSONSerialization.data(withJSONObject: jsonHeaders, options: [])
                if let headerString = String(data: data, encoding: String.Encoding.utf8) {
                    print("ResponseHeaders: \(headerString)")
                }
            } catch {
                print("Exception occurs")
            }
        }
        
        switch response.result {
        case .success(let JSON):
            
            if let jsonAttributes = JSON as? [String:Any] {
                do {
                    let data = try JSONSerialization.data(withJSONObject: jsonAttributes, options: [])
                    if let jsonString = String(data: data, encoding: String.Encoding.utf8) {
                        print("ResponseJSON: \(jsonString)")
                    }
                } catch {
                    print("Exception occurs")
                }
            } else if let data = response.data {
                if let jsonString = String(data: data, encoding: String.Encoding.utf8) {
                    print("ResponseString: \(jsonString)")
                }
            } else {
                print("Unknown response")
            }
            break
        case .failure(let error):
            
            print("ResponseError: \(error)")
        }
        print("\n\n")
    }

    
    
    static func topViewController(controller: UIViewController? = UIApplication.shared.keyWindow?.rootViewController) -> UIViewController? {
        if let nc = controller as? UINavigationController {
            if nc.viewControllers.count > 0 {
                return topViewController(controller: nc.viewControllers.last!)
            } else {
                return nc
            }
        }
        if let tabController = controller as? UITabBarController {
            if let selected = tabController.selectedViewController {
                return topViewController(controller: selected)
            }
        }
        if let presented = controller?.presentedViewController {
            return topViewController(controller: presented)
        }
        return controller
    }
    
}

struct ShortCodeGenerator {
    
    static  func random(digits:Int) -> String {
        var number = String()
        for _ in 1...digits {
           number += "\(Int.random(in: 1...9))"
        }
        return number
    }
}


extension UINavigationController {
  func popToViewController(ofClass: AnyClass, animated: Bool = true) {
    if let vc = viewControllers.last(where: { $0.isKind(of: ofClass) }) {
      popToViewController(vc, animated: animated)
    }
  }
}
extension UIViewController {
    func setCustomWidthDropDown(dropDown:DropDown, view:UIView, selectionCloser :@escaping SelectionClosure, arrData : [String]) {
        dropDown.anchorView = view
        dropDown.direction = .any
        dropDown.topOffset = CGPoint(x: 0, y:-(dropDown.anchorView?.plainView.bounds.height)!)
        dropDown.bottomOffset = CGPoint(x: 0, y:(dropDown.anchorView?.plainView.bounds.height)!)
//        dropDown.dropShadow(color: .lightGray, offSet: CGSize(width: 1, height: 2))
        dropDown.setBorder(width: 1, color: .white)
        dropDown.width = view.frame.width
        dropDown.cellHeight = 35
        dropDown.backgroundColor = .white
        dropDown.selectionBackgroundColor = .white
        dropDown.textFont = .systemFont(ofSize: 16)
        dropDown.textColor = .darkGray
        dropDown.selectedTextColor = .black
        dropDown.dataSource = arrData
        dropDown.selectionAction = selectionCloser
        dropDown.show()
    }
}
extension UIView {
    func setBorder(width: CGFloat, color: UIColor){
        self.layer.borderWidth = width
        self.layer.borderColor = color.cgColor
    }
}
