//
//  APIRequests+Profile.swift
//  NMC
//
//  Created by bansi savaj on 31/01/24.
//

import Alamofire

extension APIRequests {
    static func appProfile(requestBody : [String:Any]) -> Endpoint {
        return Endpoint(.post,
                        baseURL: API.BaseUrl.toURL(),
                        path: "update_profile.php",
                        params: requestBody,
                        encoding: URLEncoding.default,
                        useSharedHeaders: true)
    }
    static func appUserProfile(requestBody : [String:Any]) -> Endpoint {
        return Endpoint(.post,
                        baseURL: API.BaseUrl.toURL(),
                        path: "user_profile.php",
                        params: requestBody,
                        encoding: URLEncoding.default,
                        useSharedHeaders: true)
    }
}
