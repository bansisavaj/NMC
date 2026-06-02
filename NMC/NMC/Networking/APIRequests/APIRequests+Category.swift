//
//  File.swift
//  NMC
//
//  Created by bansi savaj on 12/07/23.
//

import Alamofire

extension APIRequests {
    static func getCategoryListEndPoint(requestBody : [String:Any]) -> Endpoint {
        return Endpoint(.get,
                        baseURL: API.BaseUrl.toURL(),
                        path: "category.php",
                        params: requestBody,
                        encoding: URLEncoding.default,
                        useSharedHeaders: true)
    }
    static func getSubCategoryListEndPoint(requestBody : [String:Any]) -> Endpoint {
        return Endpoint(.get,
                        baseURL: API.BaseUrl.toURL(),
                        path: "sub_category.php",
                        params: requestBody,
                        encoding: URLEncoding.default,
                        useSharedHeaders: true)
    }

    static func getComplainTypeListEndPoint(requestBody : [String:Any]) -> Endpoint {
        return Endpoint(.get,
                        baseURL: API.BaseUrl.toURL(),
                        path: "comp_list.php",
                        params: requestBody,
                        encoding: URLEncoding.default,
                        useSharedHeaders: true)
    }

    static func getRegisterUserEndPoint(requestBody : [String:Any]) -> Endpoint {
        return Endpoint(.post,
                        baseURL: API.BaseUrl.toURL(),
                        path: "insert_grv.php",
                        params: requestBody,
                        encoding: URLEncoding.default,
                        useSharedHeaders: true)
    }
}
