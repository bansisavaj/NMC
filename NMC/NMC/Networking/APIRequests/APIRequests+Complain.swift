//
//  APIRequests+Complain.swift
//  NMC
//
//  Created by bansi savaj on 13/07/23.
//

import Alamofire

extension APIRequests {
    static func appRelatedComplain(requestBody : [String:Any]) -> Endpoint {
        return Endpoint(.post,
                        baseURL: API.BaseUrl.toURL(),
                        path: "store_complaint.php",
                        params: requestBody,
                        encoding: URLEncoding.default,
                        useSharedHeaders: true)
    }
    
    static func appCheckStatusEndPoint(requestBody : [String:Any]) -> Endpoint {
        return Endpoint(.post,
                        baseURL: API.BaseUrl.toURL(),
                        path: "get_my_grievances_mobile.php",
                        params: requestBody,
                        encoding: URLEncoding.default,
                        useSharedHeaders: true)
    }
    
}
