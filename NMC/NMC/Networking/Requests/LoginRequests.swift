//
//  JobPostRequests.swift
//  UpRize
//
//  Created by Vishal_Malvi on 13/10/21.
//  Copyright © 2021 Vtech Inc. All rights reserved.
//

import UIKit

class loginRequests: Requests {
    
    static func postGenerateOTP(with params: [String:Any],completionHandler: @escaping RequestCompletion) {
        let endPoint = APIRequests.generateOTPEndPoint(requestBody: params)
        NetworkHTTPClient.performRequest(endPoint) { (requestResult) in
            switch requestResult {
            case let .success(data):
                return completionHandler(valueRequestResponse(from: data))
            case let .failure(error):
                return completionHandler(.failure(error))
            }
        }
    }
    
    static func postVerifyOTP(with params: [String:Any],completionHandler: @escaping RequestCompletion) {
        let endPoint = APIRequests.verifyOTPEndPoint(requestBody: params)
        NetworkHTTPClient.performRequest(endPoint) { (requestResult) in
            switch requestResult {
            case let .success(data):
                return completionHandler(valueRequestResponse(from: data))
            case let .failure(error):
                return completionHandler(.failure(error))
            }
        }
    }
    
    static func postResgiterUserComp(with params: [String:Any],completionHandler: @escaping RequestCompletion) {
        let endPoint = APIRequests.registerUserCompEndPoint(requestBody: params)
        NetworkHTTPClient.performRequest(endPoint) { (requestResult) in
            switch requestResult {
            case let .success(data):
                return completionHandler(valueRequestResponse(from: data))
            case let .failure(error):
                return completionHandler(.failure(error))
            }
        }
    }
    static func postResgiterUser(with params: [String:Any],completionHandler: @escaping RequestCompletion) {
        let endPoint = APIRequests.registerUserEndPoint(requestBody: params)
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
