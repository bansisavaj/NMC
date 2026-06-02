//
//  File.swift
//  NMC
//
//  Created by bansi savaj on 11/07/23.
//

import Alamofire

extension APIRequests {
    static func getContactDetailsEndPoint(requestBody : [String:Any]) -> Endpoint {
        return Endpoint(.get,
                        baseURL: API.BaseUrl.toURL(),
                        path: "nmc_contact.php",
                        params: requestBody,
                        encoding: URLEncoding.default,
                        useSharedHeaders: true)
    }
}
