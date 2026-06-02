//
//  File.swift
//  NMC
//
//  Created by bansi savaj on 13/07/23.
//

import Foundation

class StreetListRequest: Requests {
    
    static func getStreetList(param: [String:Any],completionHandler: @escaping RequestCompletion) {
        
        let endPoint = APIRequests.getStreetEndPoint(requestBody: param)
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
