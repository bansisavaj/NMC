//
//  ENewsViewModel.swift
//  NMC
//
//  Created by bansi savaj on 07/07/23.
//

import Foundation
import SwiftyJSON

class ENewsViewModel: NSObject {
    
    var eNewsData = [NewsData]()
    var eNewsDetails: NewsDetails!

    func getENewsList(with params: [String: Any],completion: @escaping (Bool) -> Void) {
        Utilities.showProgress()
        ENewsRequests.getENewsRequest(param: params) { (result) in
            DispatchQueue.main.async {
                Utilities.hideProgress()

            }
            switch result {
            case .success(let response):
                do {
                    let decoder = JSONDecoder()
                    let jsonData = try JSONSerialization.data(withJSONObject: response, options: [])
                    let model = try decoder.decode(ModelBaseNews.self, from: jsonData)
                    if model.statusCode == 200 {
                        self.eNewsData = model.data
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
    
    func getENewsDetails(with params: [String: Any],completion: @escaping (Bool) -> Void) {
        Utilities.showProgress()
        ENewsRequests.getENewsDetailsRequest(param: params) { (result) in
            DispatchQueue.main.async {
                Utilities.hideProgress()

            }
            switch result {
            case .success(let response):
                do {
                    let decoder = JSONDecoder()
                    let jsonData = try JSONSerialization.data(withJSONObject: response, options: [])
                    let model = try decoder.decode(ModelBaseNewsDetails.self, from: jsonData)
                    if model.statusCode == 200 {
                        self.eNewsDetails = model.data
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
