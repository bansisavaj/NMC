//
//  LoginViewModel.swift
//  NMC
//
//  Created by bansi savaj on 07/07/23.
//

import Foundation
import SwiftyJSON

class LoginViewModel: NSObject {
    
    var loginModel: ModelLogin!
    
    func generateOTP(with params: [String: Any],completion: @escaping (Bool) -> Void) {
        Utilities.showProgress()
        loginRequests.postGenerateOTP(with: params) { (result) in
            DispatchQueue.main.async {
                Utilities.hideProgress()

            }
            switch result {
            case .success(let response):
                do {
                    guard let userValue = try result.get() as? [String:Any] else { return }
                    let json = JSON(userValue)
                    let decoder = JSONDecoder()
                    let jsonData = try JSONSerialization.data(withJSONObject: response, options: [])
                    let model = try decoder.decode(ModelLogin.self, from: jsonData)

                    if json["status_code"] == 200 || json["status_code"] == 102 {
                        self.loginModel = model
                        completion(true)
                    } else {
                        completion(false)
                    }
                } catch {
                    presentToastViewController(message: "This mobile num is not registered")
                    completion(false)
                }
            case .failure(let error):
                print(error.message)
                presentToastViewController(message: error.message)
                completion(false)
            }
        }
    }
    func verifyOTP(with params: [String: Any],completion: @escaping (Bool) -> Void) {
        Utilities.showProgress()
        loginRequests.postVerifyOTP(with: params) { (result) in
            DispatchQueue.main.async {
                Utilities.hideProgress()

            }
            switch result {
            case .success(_):
                do {
                    guard let userValue = try result.get() as? [String:Any] else { return }
                    let json = JSON(userValue)
                    presentToastViewController(message: json[Params.msg].stringValue)
                    if json["status_code"] == 200 {
                        completion(true)
                    }  else {
                        completion(false)
                    }
                } catch {
                    presentToastViewController(message: error.localizedDescription)
                    completion(false)
                }
            case .failure(let error):
                print(error.message)
                presentToastViewController(message: error.message)
                completion(false)
            }
        }
    }
    func registerUser(with params: [String: Any],completion: @escaping (Bool) -> Void) {
        Utilities.showProgress()
        loginRequests.postResgiterUser(with: params) { (result) in
            DispatchQueue.main.async {
                Utilities.hideProgress()

            }
            switch result {
            case .success(_):
                do {
                    guard let userValue = try result.get() as? [String:Any] else { return }
                    let json = JSON(userValue)
                    if json["status_code"] == 200 {
                        completion(true)
                    }  else {
                        completion(false)
                    }
                } catch {
                    presentToastViewController(message: error.localizedDescription)
                    completion(false)
                }
            case .failure(let error):
                print(error.message)
                presentToastViewController(message: error.message)
                completion(false)
            }
        }
    }
}
