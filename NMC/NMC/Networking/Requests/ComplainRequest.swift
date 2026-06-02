//
//  ComplainRequest.swift
//  NMC
//
//  Created by bansi savaj on 13/07/23.
//

import Foundation

class ComplainRequest: Requests {
    
    static func appRelatedComplain(param: [String:Any],completionHandler: @escaping RequestCompletion) {
        
        let endPoint = APIRequests.appRelatedComplain(requestBody: param)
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
