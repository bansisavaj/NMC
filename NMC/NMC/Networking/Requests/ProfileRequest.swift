//
//  ProfileRequest.swift
//  NMC
//
//  Created by bansi savaj on 31/01/24.
//

import Foundation

class ProfileRequest: Requests {

    static func appProfile(param: [String:Any],completionHandler: @escaping RequestCompletion) {

        let endPoint = APIRequests.appProfile(requestBody: param)
        NetworkHTTPClient.performRequest(endPoint) { (requestResult) in
            switch requestResult {
                case let .success(data):
                    return completionHandler(valueRequestResponse(from: data))
                case let .failure(error):
                    return completionHandler(.failure(error))
            }
        }
    }

    static func appUserProfile(param: [String:Any],completionHandler: @escaping RequestCompletion) {

        let endPoint = APIRequests.appUserProfile(requestBody: param)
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
