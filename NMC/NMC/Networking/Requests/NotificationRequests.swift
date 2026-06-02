//
//  ProfileRequests.swift
//  UpRize
//
//  Created by Vishal_Malvi on 02/03/21.
//  Copyright © 2021 Vtech Inc. All rights reserved.
//

import UIKit

class NotificationRequests: Requests {

    static func getNotificationRequest(requestBody: [String: Any],completionHandler: @escaping RequestCompletion) {
        let endPoint = APIRequests.getNotificationListEndPoint(requestBody: requestBody)
        NetworkHTTPClient.performRequest(endPoint) { (requestResult) in
            switch requestResult {
            case let .success(data):
                return completionHandler(valueRequestResponse(from: data))
            case let .failure(error):
                return completionHandler(.failure(error))
            }
        }
    }
}
