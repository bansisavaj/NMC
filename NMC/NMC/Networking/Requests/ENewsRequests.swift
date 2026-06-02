//
//  FundsRequests.swift
//  UpRize
//
//  Created by Vishal_Malvi on 02/04/21.
//  Copyright © 2021 Vtech Inc. All rights reserved.
//

import UIKit

class ENewsRequests: Requests {
    
    static func getENewsRequest(param: [String:Any],completionHandler: @escaping RequestCompletion) {
        
        let endPoint = APIRequests.getENewsEndPoint(requestBody: param)
        NetworkHTTPClient.performRequest(endPoint) { (requestResult) in
            switch requestResult {
            case let .success(data):
                return completionHandler(valueRequestResponse(from: data))
            case let .failure(error):
                return completionHandler(.failure(error))
            }
        }
    }
    
    static func getENewsDetailsRequest(param: [String:Any],completionHandler: @escaping RequestCompletion) {
        
        let endPoint = APIRequests.getENewsDetailsEndPoint(requestBody: param)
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
