//
//  APIRequests+Role.swift
//  UpRize
//
//  Created by Vishal_Malvi on 08/11/21.
//  Copyright © 2021 Vtech Inc. All rights reserved.
//

import Alamofire

extension APIRequests {
    static func getENewsEndPoint(requestBody : [String:Any]) -> Endpoint {
        return Endpoint(.get,
                        baseURL: API.BaseUrl.toURL(),
                        path: "e-news.php",
                        params: requestBody,
                        encoding: URLEncoding.default,
                        useSharedHeaders: true)
    }
    static func getENewsDetailsEndPoint(requestBody : [String:Any]) -> Endpoint {
        return Endpoint(.get,
                        baseURL: API.BaseUrl.toURL(),
                        path: "enews_data.php",
                        params: requestBody,
                        encoding: URLEncoding.default,
                        useSharedHeaders: true)
    }
}
