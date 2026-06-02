//
//  CheckStatusViewMOdel.swift
//  NMC
//
//  Created by bansi savaj on 13/07/23.
//

import Alamofire

class CheckStatusViewModel: NSObject {
    
    var checkStatus = [CheckStatusData]()
    
    func appCheckStatus(with params: [String: Any],completion: @escaping (Bool) -> Void) {
        Utilities.showProgress()
        CheckStatusRequest.appCheckStatus(param: params) { (result) in
            DispatchQueue.main.async {
                Utilities.hideProgress()
            }
            switch result {
            case .success(let response):
                do {
                    let decoder = JSONDecoder()
                    let jsonData = try JSONSerialization.data(withJSONObject: response, options: [])
                    let model = try decoder.decode(ModelBaseCheckStatus.self, from: jsonData)
//                    if model.statusCode == "200" {
                        self.checkStatus = model.data
                        completion(true)
//                    } else {
//                        completion(false)
//                    }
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
