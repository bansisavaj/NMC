//
//  File.swift
//  NMC
//
//  Created by bansi savaj on 07/07/23.
//

import Foundation
import SwiftyJSON

class AdministrativeWingViewModel: NSObject {

    var administrativeWing = [AdministrativeWingData]()
    var administrativeWingDetails = [AdministrativeWingDetails]()

    func getAdministrativeWingList(with params: [String: Any],completion: @escaping (Bool) -> Void) {
        Utilities.showProgress()
        AdministrativeWingRequests.getAdministrativeWingRequest(parm: params) { (result) in
            DispatchQueue.main.async {
                Utilities.hideProgress()

            }
            switch result {
            case .success(let response):
                do {
                    let decoder = JSONDecoder()
                    let jsonData = try JSONSerialization.data(withJSONObject: response, options: [])
                    let model = try decoder.decode(ModelBaseAdministrativeWing.self, from: jsonData)
                    if model.statusCode == 200 {
                        self.administrativeWing = model.data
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
    
    func getAdministrativeWingDetails(with params: [String: Any],completion: @escaping (Bool) -> Void) {
        Utilities.showProgress()
        AdministrativeWingRequests.getAdministrativeWingDetailsRequest(parm: params) { (result) in
            DispatchQueue.main.async {
                Utilities.hideProgress()

            }
            switch result {
            case .success(let response):
                do {
                    let decoder = JSONDecoder()
                    let jsonData = try JSONSerialization.data(withJSONObject: response, options: [])
                    let model = try decoder.decode(ModelBaseAdministrativeWingDetails.self, from: jsonData)
                    if model.statusCode == 200 {
                        self.administrativeWingDetails = model.data
                        completion(true)
                    } else {
                        completion(false)
                    }
                } catch {
                    presentToastViewController(message: "No Data Available")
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
