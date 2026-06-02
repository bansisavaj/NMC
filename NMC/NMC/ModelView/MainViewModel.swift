//
//  MainViewModel.swift
//  NMC
//
//  Created by bansi savaj on 23/08/23.
//

import Foundation
import SwiftyJSON

class MainViewModel: NSObject {
    
    var feedbackPendingGrievances = [FeedbackPendingGrievancesModelElement]()
    var feedbackSubOptions = [FeedbackSubOptionsModel]()
    var arrDropDownString = [String]()
    var selectedDropDownId = "0"
    var currentFeedback: FeedbackPendingGrievancesModelElement!

    func getFeedbackPendingGrievances(with params: [String: Any],completion: @escaping (Bool) -> Void) {
        Utilities.showProgress()
        FeedbackPendingGrievancesRequests.getFeedbackPendingGrievancesRequest(with: params) { (result) in
            DispatchQueue.main.async {
                Utilities.hideProgress()

            }
            switch result {
            case .success(let response):
                do {
                    guard let userValue = try result.get() as? [[String:Any]] else { return }
                    let json = JSON(userValue)
                    let decoder = JSONDecoder()
                    let jsonData = try JSONSerialization.data(withJSONObject: response, options: [])
                    let model = try decoder.decode([FeedbackPendingGrievancesModelElement].self, from: jsonData)

//                    if json["status_code"] == 200 {
                    self.feedbackPendingGrievances = model
                    Utilities.hideProgress()
                    completion(true)
//                    } else {
//                        completion(false)
//                    }
                } catch {
//                    presentToastViewController(message: error.localizedDescription)
                    completion(false)
                }
            case .failure(let error):
                print(error.message)
//                presentToastViewController(message: error.message)
                completion(false)
            }
        }
    }
    func getFeedbackSubOptionsGrievances(with params: [String: Any],completion: @escaping (Bool) -> Void) {
        Utilities.showProgress()
        FeedbackPendingGrievancesRequests.getFeedbackSubOptionGrievancesRequest(with: params) { (result) in
            DispatchQueue.main.async {
                Utilities.hideProgress()
            }
            switch result {
            case .success(let response):
                do {
                    guard let userValue = try result.get() as? [[String:Any]] else { return }
                    let json = JSON(userValue)
                    let decoder = JSONDecoder()
                    let jsonData = try JSONSerialization.data(withJSONObject: response, options: [])
                    let model = try decoder.decode([FeedbackSubOptionsModel].self, from: jsonData)

//                    if json["status_code"] == 200 {
                    self.feedbackSubOptions = model
                    Utilities.hideProgress()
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
    func getFeedbackSubmitGrievances(with params: [String: Any],completion: @escaping (Bool) -> Void) {
        Utilities.showProgress()
        FeedbackPendingGrievancesRequests.getFeedbackSubmitGrievancesRequest(with: params) { (result) in
//            DispatchQueue.main.async {
                Utilities.hideProgress()

//            }
            switch result {
            case .success(_):
                do {
                    guard let userValue = try result.get() as? [String:Any] else { return }
                    let json = JSON(userValue)
                    if json["status_code"] == "200" {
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
