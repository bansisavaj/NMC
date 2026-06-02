//
//  ProfileViewModel.swift
//  NMC
//
//  Created by bansi savaj on 31/01/24.
//

import Foundation

class ProfileViewModel: NSObject {

    var profileData: ProfileData!

    func appRelatedComplain(with params: [String: Any],completion: @escaping (Bool) -> Void) {
        Utilities.showProgress()
        ProfileRequest.appProfile(param: params) { (result) in
            DispatchQueue.main.async {
                Utilities.hideProgress()
            }
            switch result {
                case .success(let response):
                    do {
                        let decoder = JSONDecoder()
                        let jsonData = try JSONSerialization.data(withJSONObject: response, options: [])
                        let model = try decoder.decode(ModelBaseComplain.self, from: jsonData)
                        if model.statusCode == "200" {
                            presentToastViewController(message: model.statusDesc)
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


    func appUserProfile(with params: [String: Any],completion: @escaping (Bool) -> Void) {
        Utilities.showProgress()
        ProfileRequest.appUserProfile(param: params) { (result) in
            DispatchQueue.main.async {
                Utilities.hideProgress()
            }
            switch result {
                case .success(let response):
                    do {
                        let decoder = JSONDecoder()
                        let jsonData = try JSONSerialization.data(withJSONObject: response, options: [])
                        let model = try decoder.decode(ModelBaseProfileUser.self, from: jsonData)
                        if model.statusCode == 200 {
                            self.profileData = model.data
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
}
