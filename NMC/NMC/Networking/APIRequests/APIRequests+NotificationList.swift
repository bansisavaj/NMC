//
//  APIRequests+Profile.swift
//  UpRize
//
//  Created by Vishal_Malvi on 02/03/21.
//  Copyright © 2021 Vtech Inc. All rights reserved.
//


import Alamofire

extension APIRequests {
    
    static func getNotificationListEndPoint(requestBody: [String: Any]) -> Endpoint {
        return Endpoint(.get,
                        baseURL: API.BaseUrl.toURL(),
                        path: "notifications.php",
                        params: requestBody,
                        encoding: URLEncoding.default,
                        useSharedHeaders: true)
    }
}
