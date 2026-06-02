//
//  ENewsViewModel.swift
//  NMC
//
//  Created by bansi savaj on 07/07/23.
//

import Foundation
import SwiftyJSON

class NotificationViewModel: NSObject {
    
    var notificationData = [NotificationData]()
    
    func getNotificationList(with params: [String: Any], completion: @escaping (Bool) -> Void) {
        Utilities.showProgress()
        NotificationRequests.getNotificationRequest(requestBody: params) { (result) in
            DispatchQueue.main.async {
                Utilities.hideProgress()
            }
            switch result {
            case .success(let response):
                do {
                    let decoder = JSONDecoder()
                    let jsonData = try JSONSerialization.data(withJSONObject: response, options: [])
                    let model = try decoder.decode(ModelBaseNotification.self, from: jsonData)
                    if model.statusCode == 200 {
                        self.notificationData = model.data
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
