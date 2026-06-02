//
//  RegisterGrievancesViewModel.swift
//  NMC
//
//  Created by bansi savaj on 12/07/23.
//

import Foundation
import SwiftyJSON
import UIKit

class RegisterGrievancesViewModel: NSObject {
    
    var grievancesCategory = [RegisterGrienvancesCategory]()
    var grievancesSubCategory = [RegisterGrienvancesSubCategory]()
    var grievancesComplainType = [ComplainTypeData]()

    func getCategoryList(with params: [String: Any],completion: @escaping (Bool) -> Void) {
        Utilities.showProgress()
        RegisterGrienavancesRequest.getCategoryList(param: params) { (result) in
            DispatchQueue.main.async {
                Utilities.hideProgress()
            }
            switch result {
            case .success(let response):
                do {
                    let decoder = JSONDecoder()
                    let jsonData = try JSONSerialization.data(withJSONObject: response, options: [])
                    let model = try decoder.decode(ModelBaseRegisterGrienvancesCategory.self, from: jsonData)
                    if model.statusCode == 200 {
                        self.grievancesCategory = model.data
                        completion(true)
                    } else {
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
    
    func getSubCategoryList(with params: [String: Any],completion: @escaping (Bool) -> Void) {
        Utilities.showProgress()
        RegisterGrienavancesRequest.getSubCategoryList(param: params) { (result) in
            DispatchQueue.main.async {
                Utilities.hideProgress()
            }
            switch result {
            case .success(let response):
                do {
                    let decoder = JSONDecoder()
                    let jsonData = try JSONSerialization.data(withJSONObject: response, options: [])
                    let model = try decoder.decode(ModelBaseRegisterGrienvancesSubCategory.self, from: jsonData)
                    if model.statusCode == 200 {
                        self.grievancesSubCategory = model.data
                        completion(true)
                    } else {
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
    func getComplainTypeList(with params: [String: Any],completion: @escaping (Bool) -> Void) {
        Utilities.showProgress()
        RegisterGrienavancesRequest.getComplainTypeyList(param: params) { (result) in
            DispatchQueue.main.async {
                Utilities.hideProgress()
            }
            switch result {
                case .success(let response):
                    do {
                        let decoder = JSONDecoder()
                        let jsonData = try JSONSerialization.data(withJSONObject: response, options: [])
                        let model = try decoder.decode(ModelBaseComplainType.self, from: jsonData)
                        if model.statusCode == 200 {
                            self.grievancesComplainType = model.data
                            completion(true)
                        } else {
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
    func getRegisterUser(with params: [String: Any], image: UIImage, completion: @escaping (Bool) -> Void) {
        Utilities.showProgress()
        RegisterGrienavancesRequest.getRegisterUser(param: params, image: image) { (result) in
            DispatchQueue.main.async {
                Utilities.hideProgress()
            }
            switch result {
            case .success(_):
                do {
                    guard let userValue = try result.get() as? [String:Any] else { return }
                    let json = JSON(userValue)
                    if json["status_code"] == "200" {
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
