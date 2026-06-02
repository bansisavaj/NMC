//
//  APIRequests+Report.swift
//  UpRize
//
//  Created by Vinay Patel on 18/07/22.
//  Copyright © 2022 Vtech Inc. All rights reserved.
//

import Foundation
import Alamofire

extension APIRequests {
    static func getAdministrativeWingEndPoint(requestBody : [String:Any]) -> Endpoint {
        return Endpoint(.get,
                        baseURL: API.BaseUrl.toURL(),
                        path: "wing_departments.php",
                        params: requestBody,
                        encoding: URLEncoding.default,
                        useSharedHeaders: true)
    }
    static func getAdministrativeDetailsWingEndPoint(requestBody : [String:Any]) -> Endpoint {
        return Endpoint(.get,
                        baseURL: API.BaseUrl.toURL(),
                        path: "administrative_wing.php",
                        params: requestBody,
                        encoding: URLEncoding.default,
                        useSharedHeaders: true)
    }
}

