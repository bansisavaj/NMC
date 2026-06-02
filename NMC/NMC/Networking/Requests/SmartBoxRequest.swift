//
//  SmartBoxRequest.swift
//  NMC
//
//  Created by bansi savaj on 10/07/23.
//

import Foundation

class SmartBoxRequest: Requests {
    
    static func smartIdeaBoxForm(param: [String:Any],completionHandler: @escaping RequestCompletion) {
        
        let endPoint = APIRequests.smartIdeaBoxFormEndPoint(requestBody: param)
        NetworkHTTPClient.performRequest(endPoint) { (requestResult) in
            switch requestResult {
            case let .success(data):
                return completionHandler(valueRequestResponse(from: data))
            case let .failure(error):
                return completionHandler(.failure(error))
            }
        }
    }
    
    static func getDepartmentList(param: [String:Any],completionHandler: @escaping RequestCompletion) {
        
        let endPoint = APIRequests.getDepartmentListEndPoint(requestBody: param)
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
